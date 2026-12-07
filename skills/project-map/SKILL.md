---
name: project-map
description: >-
  Build or refresh the `## Map` section of a repo's AGENTS.md: one row per folder or key file with
  what it is and when to open it, so agents read the map instead of the whole tree. Use when a repo
  has no map, when files or folders were added, moved or removed, or when the user says "map this
  repo", "update the map" or "index this project".
metadata:
  stage: stable
  origin: agentic
---

# project-map

The map exists so nobody has to read the tree. Build it cheaply and keep it short.

## Build or refresh

1. List names only: `git ls-files | cut -d/ -f1-2 | sort -u`, or `find . -maxdepth 2 -not -path '*/.git*'`
   when the repo isn't in git. Don't open files yet.
2. Read the README and the build/package manifest (`package.json`, `pubspec.yaml`, `build.gradle*`,
   `pyproject.toml`, `CMakeLists.txt`, `Makefile`). These usually explain most folders.
3. Open a file only when its name and the manifests leave its job unclear, and read its first
   ~30 lines, not the whole file.
4. Write or replace the `## Map` section in `AGENTS.md` (create the file if it's missing, with
   `CLAUDE.md` containing `@AGENTS.md`):

   ```markdown
   ## Map

   | Path | What it is | Open it when |
   |---|---|---|
   | `lib/features/` | One folder per feature (UI + state + data) | Changing a feature |
   | `android/app/build.gradle` | App id, signing, flavors | Release or build config work |
   ```

5. Keep it to the paths that matter, about 30 rows at most. Skip generated, vendored and build output
   folders, but name them in one row ("generated, don't edit").

## Keep it true

- Any change that adds, moves or removes a mapped path updates its row in the same commit.
- If a row turns out wrong while you work, fix it and mention it in one line.
