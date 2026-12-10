# Skills

- **grill-me** (`skills/grill-me`): interviews you relentlessly about a
  plan or design until you reach shared understanding.
- **review-walkthrough** (`skills/review-walkthrough`): generates an
  interactive HTML walkthrough of a branch's diff, with explanations and review
  findings. Invoke explicitly. Vendored from
  [trailofbits/skills](https://github.com/trailofbits/skills/tree/main/plugins/review-walkthrough/skills/review-walkthrough)
  (CC-BY-SA-4.0).

## Install without plugins

Copies the skills into `~/.claude/skills/`. Requires `bash`.

```bash
git clone https://github.com/soofaloofa/skills
cd skills
make install      # or ./install.sh
```

Restart Claude Code afterwards. To remove everything:

```bash
make uninstall
```

Set `CLAUDE_DIR` to install somewhere other than `~/.claude`.

## Install as a plugin

```bash
claude plugin marketplace add soofaloofa/skills
claude plugin install kevinsookocheff-skills@kevinsookocheff-skills
```

For local testing: `claude --plugin-dir .`
