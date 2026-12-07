# lazy

lazyexec's Claude Code plugin: a trimmed fork of [affaan-m/ECC](https://github.com/affaan-m/ECC),
cut down to one stack plus our own preferences. Installed as `lazy@lazy`; skills are called
`lazy:<name>`.

## Map

| Path | What it is | Open it when |
|---|---|---|
| `.claude-plugin/plugin.json` | Plugin manifest (name, version, userConfig: `hooks_enabled` off by default) | Renaming, versioning, changing options |
| `.claude-plugin/marketplace.json` | Makes this repo its own marketplace (`lazy`) | Changing how it installs |
| `skills/<name>/SKILL.md` | Skills (68 from ECC + ours: `project-map`, `clean-commit`) | Using or editing one skill. Pick by its `description`; don't browse the folder |
| `agents/<name>.md` | Subagents (34) | Delegating to or editing one |
| `commands/<name>.md` | Slash commands (28), `/lazy:<name>` | Using or editing one |
| `rules/<lang>/` | ECC coding rules for our languages (not auto-loaded) | Writing code in that language and you want ECC's conventions |
| `hooks/hooks.json`, `scripts/` | Upstream ECC hooks + the Node scripts they run (off unless `hooks_enabled`) | Turning hooks on or debugging them |
| `REMOVED.md` | Ledger of everything dropped from upstream, with how to restore it | A skill/agent/command is referenced but missing. Search by name, don't read it whole |
| `src/`, `schemas/`, `manifests/`, `config/`, `contexts/`, `scaffolds/`, `plugins/`, `workflows/`, `mcp-configs/` | Upstream ECC support code used by its scripts and installers | Only when a hook or script needs it |

## Rules for this repo

- **Keep it lean.** Something only gets added if it fits our stack (Flutter/Dart, Android/Kotlin/Java,
  C/C++ and kernels, TS/React/Next/Node/Prisma/Postgres/Redis, Python, Docker) or our workflow.
- **Nothing is lost.** Whatever you remove gets a row in `REMOVED.md`: kind, name, path, why.
- **Don't rewrite upstream files** just to fix "see also" links to removed items, so upstream merges
  stay clean. `REMOVED.md` resolves those.
- **Our own additions** carry `metadata.origin: lazy` in their frontmatter.
- **Public repo.** Never put machine-specific details (IPs, paths under `~/empire`, client names,
  tokens) here. Those belong in the private agent hub.
- **Syncing upstream:**
  `git fetch upstream && git merge upstream/main`. Re-run the trim for any new upstream items you
  don't want, log them in `REMOVED.md`, then bump `version` (`<upstream>-lazy.<n>`) in
  `plugin.json`, `marketplace.json` and `VERSION`.
- **After pushing,** re-pin the installed plugin from the hub: `agentic plugin update lazy@lazy`.
