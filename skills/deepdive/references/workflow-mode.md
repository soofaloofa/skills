# Dynamic Workflow mode

A fixed pipeline of fresh, stateless sub-agent calls (no persistent worker): **plan → explore → finalize**, with a reserve of trailing rounds for synthesis. Frontier/seen/rounds are tracked by `wf-*` script commands. Each "round" = one batch of parallel investigations (each becomes a cycle file, so findings, stagnation-free accounting and the report work as in agent mode). Model pins are not used (default model). Prompts MUST fence untrusted text: prefix with `python3 $E notice` text and wrap questions/findings with `fence`.

Run (campaign already `start`ed):

1. `wf-next <id>`:
   - `action: "plan"` → no sub-questions given. Run its `prompt` in a sub-agent; reply JSON → `wf-plan <id>` (stdin), then `wf-next` again.
   - `action: "investigate"` → for each item in `batch` (all in ONE message, parallel Agent calls, at most `per_round`): "Research this sub-question using <sources or 'any available source'> and report concise, well-evidenced findings (cite sources)." with Main question and Sub-question fenced.
2. Collect results. Ask one sub-agent (JSON reply `{"sub_questions":[{text,priority}]}`) to **propose up to `per_round` NEW follow-up sub-questions** not already investigated, given the recent findings (`wf-findings <id> --recent <per_round>`). Ask another (reply `{"done":bool,"reason":""}`) the **synthesis check**: "is the main question sufficiently answered [against this definition of done: …]?" with all findings (`wf-findings <id>`).
3. `echo '{"results":[{"text","summary","key_insight","evidence_strength","sources_checked"}],"proposals":[...],"done":true|false}' | python3 $E wf-record <id>`. Show a one-line progress update (round, new findings, frontier size).
4. Repeat from 1 until `action: "finalize"` (done, frontier empty, or reserve zone reached; `max_cycles` is the round budget). Honor Pause/Stop requests from the user between rounds (`action <id> pause|stop`; on resume, `wf-next` continues from saved state).
5. Finalize: sub-agent writes "a clear, well-structured final research report answering the main question. Include an executive summary, key findings with evidence, and open gaps." (main question + `wf-findings` fenced). Pipe the report to `wf-finish <id>` (writes `FINDINGS.md`, settles `complete`/`failed`). Summarize like the agent loop's final summary, plus open follow-ups.

Not available in workflow mode: model pinning, mid-run added sub-questions (`ask`), nudges, worker questions.
