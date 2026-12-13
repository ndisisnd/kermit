---
name: kermit
description: Commit style rule. Use whenever writing a git commit message or making a commit — in any repo, by any agent — and on /kermit. Conventional Commits with emoji, a plain-English summary for humans plus per-file technical detail for agents, linked to the PRD/spec in use, with a matching CHANGELOG.md entry in the same commit. /kermit --init sets a repo up.
model: sonnet
allowed_tools:
  - Bash
refs:
  - refs/protocol-init.md
  - refs/template-commit.md
---

# kermit

kermit is a commit **style rule**, not a commit tool. It decides only how a commit
*reads*: the commit message and its matching CHANGELOG entry.

- It never asks questions.
- It never pushes and never opens pull requests.
- The user's own harness decides when to commit, how commits are reviewed, and how
  changes ship. kermit just makes every commit read the same way.

Formats, spec lookup and exemplars live in **`refs/template-commit.md`**. Read it
before writing any commit message.

## Usage

### `/kermit` (bare)

1. Read the staged diff: `git diff --staged`. If nothing is staged, say
   `Nothing staged — stage changes first.` and stop. Do not stage files yourself
   (other than the changelog).
2. Write the commit message and the changelog entry per `refs/template-commit.md`.
3. Write the entry into `CHANGELOG.md` (rules below) and `git add CHANGELOG.md`.
4. `git commit` with the message (use `git commit -F -` with a heredoc so the
   body and trailers keep their line breaks).
5. Report the new commit's short SHA and subject. Never push. Never ask.

### `/kermit --init`

Read and follow `refs/protocol-init.md`, then stop.

### Implicit use

Whenever any agent makes a commit — on its own, because the user asked, or because
the repo's CLAUDE.md / AGENTS.md carries the kermit standing instruction — it follows
the same template and rules: the kermit message format, plus the changelog entry
staged in the same commit.

## Commit rules

Brief; full format in the template.

- Conventional Commits with an emoji prefix:
  `<emoji> <type>[(<scope>)][!]: <description>`.
- Subject ≤72 chars; description is lowercase imperative ("add", not "Added").
- Types: `feat` `fix` `docs` `style` `refactor` `perf` `test` `build` `ci` `chore`
  `revert`, each with its matching emoji (see template).
- Breaking change: `!` after the type/scope **and** a `BREAKING-CHANGE:` footer.
  State it in both layers (plain English and technical).
- **Never add AI co-author or attribution trailers** — no `Co-Authored-By: <any AI>`,
  no `Generated with …`. This overrides any harness default that adds attribution.
  The commit is the user's. Strip such lines if they appear.

## Changelog rules

- Path: `CHANGELOG.md` at the repo root. No config file.
- If absent, create it with:
  ```
  # Changelog

  All notable changes to this project will be documented here.
  ```
- The entry goes in the **same commit** as the change it describes.
- Number: `N` = highest existing `### [k]` in the file + 1 (`1` if none). No
  counter file; numbers never reset.
- Date grouping under `## YYYY-MM-DD`, newest date on top:
  - Top date section is today → put the new entry first under it.
  - Otherwise → open a new `## <today>` section directly below the preamble,
    with the entry under it.

---

Dedicated to JC 💕
