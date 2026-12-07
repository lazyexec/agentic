# lazy

A fork of [ECC](https://github.com/affaan-m/ECC) by Affaan Mustafa (MIT), packaged as a
Claude Code plugin. Everything from ECC is kept: 328 skills, 72 agents, 99 commands, hooks, rules and
docs. On top of that:

- **Renamed** to `lazy` (plugin and marketplace), so skills are `lazy:<name>` and commands `/lazy:<name>`.
- **Hooks off by default** (`hooks_enabled: false`). Turn them on with `claude plugin configure lazy@lazy`.
- **Ponytail built in:** [ponytail](https://github.com/DietrichGebert/ponytail) by Dietrich Gebert
  (MIT) is included whole under `vendor/ponytail/`. That covers lazy senior dev mode, always on through its
  hooks, plus `ponytail-review`, `-audit`, `-debt`, `-gain`, `-help` and the status band.
- **Two added skills:** `project-map` (keeps a map-first repo index in AGENTS.md) and
  `clean-commit` (commit and PR hygiene, no AI attribution).

Ours (the only files that differ from upstream ECC): `.claude-plugin/plugin.json`,
`.claude-plugin/marketplace.json`, `VERSION`, `AGENTS.md`, `CLAUDE.md`, `README.md`,
`skills/project-map/`, `skills/clean-commit/`, `vendor/`, `hooks/ponytail.json`,
`hooks/ponytail-band.json`, `hooks/ponytail-band/`, `scripts/lazy-update-ponytail.sh`.

## Install

```sh
claude plugin marketplace add lazyexec/lazy
claude plugin install lazy@lazy
```

## Credit

All ECC content is © Affaan Mustafa and contributors, under the MIT license in [LICENSE](LICENSE).
Ponytail is © Dietrich Gebert, under the MIT license in [vendor/ponytail/LICENSE](vendor/ponytail/LICENSE).
