# lazy

A trimmed, opinionated fork of [ECC](https://github.com/affaan-m/ECC) by Affaan Mustafa (MIT),
built as a Claude Code plugin.

ECC ships 328 skills, 72 agents and 99 commands for every language and industry. **lazy**
keeps what one stack needs and adds a few house rules:

| | Kept from ECC | Added here |
|---|---|---|
| Skills | 68: Flutter/Dart, Android/Kotlin/Java, C/C++, TS/React/Next/Vite/Node, Prisma/Postgres/Redis, Python, Docker, plus general engineering (TDD, security, review, planning, git, docs, a11y, agent engineering) | `project-map` (map-first repo index), `clean-commit` (commit/PR hygiene) |
| Agents | 34 reviewers, build-error resolvers and planners for those languages | n/a |
| Commands | 28 (`/lazy:flutter-build`, `/lazy:kotlin-review`, `/lazy:pm2`, ...) | n/a |
| Hooks | All of ECC's, **off by default** (`hooks_enabled: false`) | n/a |

Everything removed is listed in [REMOVED.md](REMOVED.md), with the upstream commit to restore it from.

## Install

```sh
claude plugin marketplace add lazyexec/lazy
claude plugin install lazy@lazy
# optional: turn on ECC's hooks
claude plugin configure lazy@lazy
```

## Credit

All ECC content is © Affaan Mustafa and contributors, under the MIT license in [LICENSE](LICENSE).
