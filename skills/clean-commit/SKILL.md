---
name: clean-commit
description: >-
  Commit hygiene before any git commit or PR: one change per commit, imperative message, no AI
  attribution, no secrets or build output staged. Use whenever you are about to commit, write a
  commit message, or open a PR, and when the user says "commit this" or "make a PR".
metadata:
  stage: stable
  origin: agentic
---

# clean-commit

## Before staging

1. Run `git status --short` and read every path.
2. Never stage: `.env*` (except `.env.example`), `*.keystore`, `*.jks`, `local.properties`,
   `google-services.json` with real keys, `.credentials.json`, tokens, `builds/`, `build/`, `dist/`,
   `node_modules/`. If one is untracked and not ignored, add it to `.gitignore` instead.
3. Stage by path (`git add <paths>`), not `git add -A`, unless the status was all yours.

## The commit

- One logical change. If the diff does two things, make two commits.
- Subject: imperative mood, ≤ 72 chars, no trailing period ("Add retry to upload", "Fix null crash on login").
- Body only when the why isn't obvious: one short paragraph.
- No AI attribution of any kind: no `Co-Authored-By` lines for an AI, no "Generated with ..." footer.

## Before pushing or opening a PR

- Push only when the user asked. On the default branch, create a branch first.
- PR text follows the same rules: what changed and why, how it was tested, no attribution footer.
