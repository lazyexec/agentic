# lazy

A fork of [ECC](https://github.com/affaan-m/ECC) by Affaan Mustafa (MIT), packaged as a
Claude Code plugin. Everything from ECC is kept: 328 skills, 72 agents, 99 commands, hooks, rules and
docs. On top of that:

- **Renamed** to `lazy` (plugin and marketplace), so skills are `lazy:<name>` and commands `/lazy:<name>`.
- **Hooks off by default** (`hooks_enabled: false`). Turn them on with `claude plugin configure lazy@lazy`.
- **Ponytail included:** [ponytail](https://github.com/DietrichGebert/ponytail) by Dietrich Gebert
  (MIT), vendored unmodified under `vendor/ponytail/` and offered by this marketplace as its own
  plugin, `ponytail@lazy`, with all of its names, hooks and band unchanged.
- **Two added skills:** `project-map` (keeps a map-first repo index in AGENTS.md) and
  `clean-commit` (commit and PR hygiene, no AI attribution).

Ours (the only files that differ from upstream ECC): `.claude-plugin/plugin.json`,
`.claude-plugin/marketplace.json`, `VERSION`, `AGENTS.md`, `CLAUDE.md`, `README.md`,
`skills/project-map/`, `skills/clean-commit/`, `vendor/`, `scripts/lazy-update-ponytail.sh`.

## Install

```sh
claude plugin marketplace add lazyexec/lazy
claude plugin install lazy@lazy
claude plugin install ponytail@lazy
```

## Credit

All ECC content is © Affaan Mustafa and contributors, under the MIT license in [LICENSE](LICENSE).
Ponytail is © Dietrich Gebert, under the MIT license in [vendor/ponytail/LICENSE](vendor/ponytail/LICENSE).
