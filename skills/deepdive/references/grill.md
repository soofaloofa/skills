# Grill me — the question-tree planner

Grows a tree of nodes before any research time is spent. Node: `{id, parent|null, kind: "root"|"clarifier"|"research", text, recommended (clarifier), answer (clarifier), origin ("grill" for research), status}`. Max depth 4 (a node at depth 4 cannot be expanded); ≤5 children per expand.

Loop:
1. Build the expand prompt: `echo '{"question": "...", "tree": [...], "node_id": null}' | python3 $E grill-prompt` (node_id null = root; otherwise the node being expanded; the script refuses depth ≥4).
2. Run it in a **fresh sub-agent with no tools** (`Agent`, cheapest model, e.g. `haiku`, 60s mindset) and pipe the reply into `python3 $E grill-nodes --parent <node_id|"">` → `{nodes:[...]}` with fresh ids. Empty `nodes` ⇒ "Grill unavailable".
3. Show the children. For each **clarifier**, ask the user (AskUserQuestion; offer the `recommended` answer, an "other" free-text, and "skip"); record the answer on the node. For each **research** node, ask keep/drop. The user may expand any kept/answered node again (go to 1 with that `node_id`) or stop.
4. Result: `sub_questions` = kept research nodes' text (origin `grill`); `scope_constraints` = `[{q: clarifier.text, a: answer}]` for answered clarifiers; `grill_tree` = the full tree (store in the campaign config; `grill-save <id>` to update later). Suggested max cycles come from `validate`.

## Challenge mode (fork)
Seed the root with: "Challenge the findings of the previous campaign: <parent question>", include a short digest of the parent's `FINDINGS.md` (fenced) in the `question` field, and instruct (prepend to question) to propose research nodes that test the weakest or least-evidenced claims, contradictions, and missing perspectives, and clarifiers about what the user wants challenged.
