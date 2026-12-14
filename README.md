# Skills

- **deepdive** (`skills/deepdive`): deep research with persistent
  knowledge base.
- **grill-me** (`skills/grill-me`): interviews you relentlessly about a
  plan or design until you reach shared understanding.
- **review-walkthrough** (`skills/review-walkthrough`): generates an
  interactive HTML walkthrough of a branch's diff, with explanations and review
  findings.

## Install as a plugin

```bash
npx skills install -g https://github.com/soofaloofa/skills
```

## /deepdive

**Hand a research question to an agent that keeps working, and come back
to a report.**

Start a new Claude Code session, and type `/deepdive <your question>`.

`/deepdive` give it a question and it runs a **campaign**: a research
agent works through the question in cycles, writes down what it found
after every cycle, and stops by itself when your definition of done is
met, when it runs out of cycles, or when it stops making progress. The
finished report can be exported as a shareable HTML artifact or saved as
a knowledge file.

### The problem it solves

A question worth researching rarely fits in one chat turn. You ask, read
the answer, notice what it skipped, ask again, and an hour later the
useful parts are scattered across a conversation. Nothing records which
parts of the question are actually answered, how well the claims are
supported, or what is still weak. And the agent never checks its own work
against a goal you set; it just stops when the reply feels finished.

`/deepdive` turns that loop into a campaign:

- It **keeps a checklist** of sub-questions and marks each one answered
  as evidence comes in.
- It **writes every cycle's findings and sources to disk**, with an
  evidence strength (strong, moderate, weak), so nothing lives only in
  the chat.
- It **checks against your Definition of Done** each cycle and ends the
  run when the goal is verified.
- It **notices stalls**: five cycles in a row with nothing new ends the
  run instead of looping forever.
- It **reserves the last cycles for synthesis**, so a run that hits its
  budget still delivers a consolidated answer rather than exploring right
  up to the cap.

It is told to research and report, not to act. That is a convention, not
a permission boundary: the workers are Claude Code sub-agents with your
session's tools (see [Settings & data](#settings--data)).

### Subcommands

| Command                         | What it does                                                                       |
| ---                             | ---                                                                                |
| `/deepdive list`                | List campaigns with status and cycle counts                                        |
| `/deepdive status [id]`         | Findings, sub-question checklist, pending question                                 |
| `/deepdive pause` / `stop [id]` | Pause or stop the active campaign                                                  |
| `/deepdive resume [id]`         | Continue a paused, stopped, stalled, or failed campaign                            |
| `/deepdive nudge <text>`        | Give the agent a direction for its next cycle                                      |
| `/deepdive ask <text>`          | Add a sub-question mid-campaign (Agent mode)                                       |
| `/deepdive answer <text>`       | Answer a question the agent is waiting on                                          |
| `/deepdive report [id]`         | Show the report in copyable sections                                               |
| `/deepdive export [id]`         | Build a shareable HTML report (published as an artifact if that tool is available) |
| `/deepdive knowledge [id]`      | Save the redacted findings as a markdown file                                      |
| `/deepdive fork [id]`           | Start a follow-up campaign that challenges these findings                          |
| `/deepdive delete [id]`         | Delete a campaign and its files                                                    |
