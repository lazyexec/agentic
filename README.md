# lazy

A fork of [ECC](https://github.com/affaan-m/ECC) by Affaan Mustafa (MIT), packaged as a
Claude Code plugin. Everything from ECC is kept: 328 skills, 72 agents, 99 commands, hooks, rules and
docs. On top of that:

- **Renamed** to `lazy` (plugin and marketplace), so skills are `lazy:<name>` and commands `/lazy:<name>`.
- **Hooks off by default** (`hooks_enabled: false`). Turn them on with `claude plugin configure lazy@lazy`.
- **Two added skills:** `project-map` (keeps a map-first repo index in AGENTS.md) and
  `clean-commit` (commit and PR hygiene, no AI attribution).

Ours (the only files that differ from upstream): `.claude-plugin/plugin.json`,
`.claude-plugin/marketplace.json`, `VERSION`, `AGENTS.md`, `CLAUDE.md`, `README.md`,
`skills/project-map/`, `skills/clean-commit/`.

## Install

```sh
claude plugin marketplace add lazyexec/lazy
claude plugin install lazy@lazy
```

## Credit

All ECC content is © Affaan Mustafa and contributors, under the MIT license in [LICENSE](LICENSE).
