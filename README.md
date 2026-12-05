# Skills

- **grill-me** (`skills/grill-me`): interviews you relentlessly about a
  plan or design until you reach shared understanding.
- **ralph-loop** (`plugins/ralph-loop`): Ralph Wiggum loop
  (`/ralph-loop`, `/cancel-ralph`).

## Install without plugins

Copies the skill and commands into `~/.claude/` and registers the ralph-loop
Stop hook in `~/.claude/settings.json`. Requires `bash` and `python3`.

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
claude plugin install ralph-loop@kevinsookocheff-skills
```

For local testing: `claude --plugin-dir .`
