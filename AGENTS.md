# 4kd plugins

This public repository owns the Codex and Claude marketplaces and plugins.
Keep examples fictional. Review every changed file, link, and commit message
for private information before pushing.

- Keep both marketplaces pointed at `./4kd`. Both plugins share the skill,
  MCP configuration, and icon under `4kd/`.
- Edit `4kd/skills/4kd/SKILL.md` for workflow changes. Keep the instructions
  consistent with the available MCP tools. Use sample data and preserve the
  distinction between private drafts and sharing.
- Bump both plugin versions together when changing installed files. Keep
  installation instructions in both READMEs current.
- Run `ruby script/validate.rb` from the repository root. With Claude Code
  installed, also run `claude plugin validate .claude-plugin/marketplace.json --strict`
  and `claude plugin validate 4kd --strict`.
- Publish through `main`. Verify CI and run the README installation commands
  with fresh temporary `CODEX_HOME` and `CLAUDE_CONFIG_DIR` directories.
  Check the installed version, skill, and MCP endpoint in both clients.
