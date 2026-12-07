# lazy

lazyexec's Claude Code plugin: a fork of [affaan-m/ECC](https://github.com/affaan-m/ECC) with everything
kept, renamed, and our own preferences added. Installed as `lazy@lazy`; skills are called `lazy:<name>`.

## Map

| Path | What it is | Open it when |
|---|---|---|
| `.claude-plugin/plugin.json` | Plugin manifest (name, version, userConfig: `hooks_enabled` off by default) | Renaming, versioning, changing options |
| `.claude-plugin/marketplace.json` | Makes this repo its own marketplace (`lazy`) | Changing how it installs |
| `skills/<name>/SKILL.md` | 330 skills (ECC's 328 + ours: `project-map`, `clean-commit`) | Using or editing one skill. Pick by its `description`; never browse the folder |
| `agents/<name>.md` | 72 subagents | Delegating to or editing one |
| `commands/<name>.md` | 99 slash commands, `/lazy:<name>` | Using or editing one |
| `rules/<lang>/` | ECC coding rules per language (not auto-loaded) | Writing code in that language and you want ECC's conventions |
| `hooks/hooks.json`, `scripts/` | ECC hooks + the Node scripts they run (off unless `hooks_enabled`) | Turning hooks on or debugging them |
| `vendor/ponytail/` | Pristine copy of [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) at `vendor/ponytail.PIN`. Its 6 skills load as `lazy:ponytail*` | Never edit; refresh with `scripts/lazy-update-ponytail.sh` |
| `hooks/ponytail.json` | Ponytail's hooks (SessionStart / SubagentStart / UserPromptSubmit), **always on** | Debugging ponytail activation |
| `hooks/ponytail-band.json`, `hooks/ponytail-band/` | Ponytail's status band, with the state owner renamed `ponytail` → `lazy` (Claude requires the owning plugin's name) | Band issues |
| `.mcp.json` | chrome-devtools MCP, starts with the plugin | Browser debugging; remove it here if it's unwanted |
| `docs/`, `examples/`, `the-*-guide.md` | Upstream ECC documentation | Only when a skill points to a doc, or you're learning ECC itself |
| `tests/`, `.github/` | Upstream test suite and CI | Changing ECC's scripts |
| `.agents/`, `.codex/`, `.cursor/`, `.kiro/`, `.opencode/`, `.gemini/`, `pi/` and other dot-folders | ECC's packaging for other agent tools | Using lazy outside Claude Code |
| `src/`, `schemas/`, `manifests/`, `config/`, `ecc2/`, `docker/`, `integrations/`, `legacy-command-shims/` | Upstream support code and extras | Only when a hook or script needs it |

## Rules for this repo

- **Don't strip.** Upstream content stays. Our changes are limited to the files listed under
  "Ours" in the README, which keeps upstream merges painless.
- **Our own additions** carry `metadata.origin: lazy` in their frontmatter.
- **Public repo.** Never put machine-specific details (IPs, paths under `~/empire`, client names,
  tokens) here. Those belong in the private agent hub.
- **Syncing upstream:**
  `git fetch upstream && git merge upstream/main`. Keep ours on conflicts in the "Ours" files, then
  bump `version` (`<upstream>-lazy.<n>`) in `plugin.json`, `marketplace.json` and `VERSION`.
- **After pushing,** re-pin the installed plugin from the hub: `agentic plugin update lazy@lazy`.
