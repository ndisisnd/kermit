# kermit --init

Set this repo up for the kermit commit style. Ask nothing. Run straight through. Do not commit:
leave every change in the working tree for the user's harness to commit. Re-running changes
nothing. Work from the repo root (`cd "$(git rev-parse --show-toplevel)"`).

Track what you change as you go; step 4 reports it.

## 1. Changelog

If `CHANGELOG.md` is absent, create it with exactly this content. Never overwrite an existing one.

```
# Changelog

All notable changes to this project will be documented here.
```

Check with `test -f CHANGELOG.md`.

## 2. Standing instruction

Apply this block to `CLAUDE.md`, and to `AGENTS.md` only if it already exists. Never create `AGENTS.md`.

```
<!-- kermit -->
## Commits

Every git commit in this repo follows the kermit style. Before writing any commit message, read the kermit skill (`~/.claude/skills/kermit/SKILL.md`) and its template, and add the matching `CHANGELOG.md` entry in the same commit.
<!-- /kermit -->
```

For each target file:

- File absent (`CLAUDE.md` only): create it containing the block.
- File present, no marker (`grep -q '<!-- kermit -->' FILE` fails): append a blank line, then the block, at the end.
- Marker present: replace everything from `<!-- kermit -->` through `<!-- /kermit -->` with the block above.
  If the text is already identical, change nothing. Touch nothing outside the markers.

## 3. Clean up kermit v3 leftovers

Skip silently whatever is absent.

- **Old state directories.** For `.claude/kermit/` and `.codex/kermit/`:
  if `git ls-files DIR` lists any file, run `git rm -q -r -f DIR`. Then `rm -rf DIR` for anything left.
  (`git rm` only stages the deletion. Do not commit.)
- **`.gitignore`.** Delete every line that mentions `.claude/kermit/` or `.codex/kermit/`.
  Leave all other lines and their order untouched. Only rewrite the file if a line matched:
  ```
  grep -qE '\.(claude|codex)/kermit/' .gitignore && {
    grep -vE '\.(claude|codex)/kermit/' .gitignore > .gitignore.tmp; mv .gitignore.tmp .gitignore; }
  ```
  If `grep -v` leaves zero lines it exits 1 but still writes the empty file, so the `mv` is still correct. Do not treat that as a failure.
- **Hooks.** In `.claude/settings.json` and `.claude/settings.local.json`, delete every hook whose
  `command` contains `kermit-merge-guard.sh` or `commit_cl_cache`.
  Then delete any matcher block left with an empty `hooks` array.
  Then delete any hook-event key (`PreToolUse`, `Stop`, and so on) left with an empty array.
  Then delete the `hooks` object if it is now empty.
  Leave every other key exactly as it was, including indentation.
  Do not touch a file with no match.
  Use the file tools, or a short `python3` or `node` script (`jq` may not be installed).
  Keep the file's existing 2-space indent and trailing newline.

## 4. Report

Finish with a short plain-English list, one bullet per change: created, added, updated or removed.
Name each file. Example: "Created CHANGELOG.md", "Added the commit rule to CLAUDE.md",
"Removed the old kermit hooks from .claude/settings.json".

If nothing changed, say only: "kermit is already set up here — nothing to do."
