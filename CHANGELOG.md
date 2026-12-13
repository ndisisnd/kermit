# Changelog

All notable changes to this project will be documented here.

## 2026-12-14

### [45] — BREAKING: release v4.0.0 — kermit is now a lightweight commit style rule

kermit v4 decides only how a commit reads. Every commit gets a plain-English summary
for people and file-by-file detail for agents, linked to the spec being worked on,
plus a matching changelog entry. Your own setup decides when to commit and how work
ships. Set a repo up once with `/kermit --init`; upgrading from v3 means re-running
the installer, then `--init` in each repo. This completes the v4 plan.

Spec: kermit-v4.0.0 (.nxtup/done/kermit-v4.0.0.md)

- Release: tagged `v4.0.0` in git — versions are recorded as tags from now on (no `package.json`, no new `RELEASES.md` section)
- Removed in v4: `--pr`, `--release`, `--changelog-sync`, `--changelog-reset`, approval gates, push, Codex support, the npm package, `pref.json` / `state.json`
- Skill shrank from about 1,000 lines over 13 files to about 280 lines over 3 files

### [44] — kermit v4 now sets up and runs on its own repo

The new version is installed and kermit's own repo is set up with it, so every
commit here follows the v4 style from now on. The old version's settings are
cleared out. This is phase 5 of the v4 plan.

Spec: kermit-v4.0.0 (.nxtup/in progress/kermit-v4.0.0.md)

- `.gitignore`: removed the `.claude/kermit/pref.json` and `.claude/kermit/state.json` lines — v3 settings no longer exist
- Outside git: installed v4 to `~/.claude/skills/kermit` (matches the repo); removed the untracked `.claude/kermit/`; the standing instruction went into the private `CLAUDE.local.md` instead of a new `CLAUDE.md`, by choice

### [43] — The docs now describe kermit as a commit style rule

The README and the agent-facing summary now explain what kermit v4 does, how to
set it up, what a commit looks like and how to upgrade from v3, without the removed
features. The old release notes stay as history. This is phase 4 of the v4 plan.

Spec: kermit-v4.0.0 (.nxtup/in progress/kermit-v4.0.0.md)

- `README.md`: rewritten for v4 — what and why, install, `--init`, one example commit and changelog entry with a `Spec:` line, spec lookup, fit with your harness, upgrading from v3, trimmed FAQ (287 → 242 lines)
  - dropped the v3 demo gif reference and the "modes: 4" badge; `asset/kermit_demo_1.gif` stays on disk
- `llms.txt`: describes v4; links only to files that exist; Codex section removed
- `RELEASES.md`: note that release notes stop at v3.3.0; later changes live in `CHANGELOG.md` and git tags

### [42] — BREAKING: kermit installs for Claude Code only, from one script

Kermit now has a single way in: the install script, for Claude Code. The npm
package, the Codex support files and the leftover settings and hooks from the old
version are gone, so there is less to keep in step. This is phase 3 of the v4 plan.

Spec: kermit-v4.0.0 (.nxtup/in progress/kermit-v4.0.0.md)

- `install.sh`: Claude Code only — `--codex` / `--all`, `AGENTS_FILES` and the `pref.json` / `state.json` template fetches removed; closing message describes v4 and the upgrade path
- `bin/kermit.js`, `package.json`: removed — npm package dropped
- `skills/kermit/agents/`: removed — Codex adapter files
- `skills/kermit/pref.json`, `skills/kermit/state.json`: removed — settings and counter templates
- `.claude/settings.json`: removed — only held the old `commit_cl_cache` changelog hooks
- `.github/workflows/ci.yml`: dropped the npm-files and Codex-adapter checks; `package.json` and `bin/**` removed from the trigger paths
- `skills/kermit/SKILL.md`, `skills/kermit/refs/template-commit.md`: breaking-change footer is now `BREAKING-CHANGE:` — a space in the name stopped git reading the `Spec:` trailer
- `.gitignore`: ignore `.nxtup/` plan files

### [41] — Set up kermit in one step, with no questions

Running kermit's setup now does everything in one pass without asking anything:
it creates the changelog, adds a standing "every commit follows kermit" rule to the
project's instructions file, and clears out leftovers from the old version. This is
phase 2 of the v4 plan.

Spec: kermit-v4.0.0 (.nxtup/in progress/kermit-v4.0.0.md)

- `skills/kermit/refs/protocol-init.md`: rewritten — no questions and no commit; creates `CHANGELOG.md` if absent
  - adds the `<!-- kermit -->` standing-instruction block to `CLAUDE.md` (created if absent) and to `AGENTS.md` only if it exists; refreshes the block in place on re-run
  - removes v3 leftovers: `.claude/kermit/` and `.codex/kermit/`, their `.gitignore` lines, and `kermit-merge-guard.sh` / `commit_cl_cache` hooks in `.claude/settings*.json`
  - safe to re-run: reports "nothing to do" when already set up

### [40] — BREAKING: kermit becomes a commit style rule, not a commit tool

Kermit now only decides how a commit reads: a plain-English summary for people,
file-by-file detail for agents, linked to the spec being worked on. This is phase 1
of the v4 plan; the old approval questions, pushing, pull-request and release modes
are gone.

Spec: kermit-v4.0.0 (.nxtup/in progress/kermit-v4.0.0.md)

- `skills/kermit/SKILL.md`: rewritten as a style rule — bare `/kermit` commits staged changes and never pushes or asks; `--init` is the only flag; triggers on any commit
- `skills/kermit/refs/template-commit.md`: new — two-layer template for commit and changelog, spec lookup order, `Spec:` trailer, exemplars
- `skills/kermit/refs/`: removed `changelog-protocol.md`, `protocol-commit.md`, `protocol-pr.md`, `protocol-release.md`, `protocol-changelog-sync.md`, `protocol-subagent.md`, `template-release.md`, `changelog-reset.md`
- `install.sh`: `REFS` list is now `protocol-init.md` and `template-commit.md`
- Follow-up: `agents/`, `pref.json`, `state.json` and the Codex install options still ship until phase 3

## 2026-10-17

### [39] — Release reminder on merge to main retired; `--init` cleans up the old hook

- `skills/kermit/hooks/kermit-merge-guard.sh`: Removed — the merge-to-main reminder hook
- `skills/kermit/refs/protocol-init.md`: Changed — guard question and `release_guard` dropped; new legacy cleanup removes any leftover `kermit-merge-guard.sh` hook from `.claude/settings*.json` on every init path
- `skills/kermit/refs/protocol-release.md`: Changed — release mode is reached via `--release` only
- `skills/kermit/refs/protocol-subagent.md`: Changed — Codex `AGENTS.md` snippet trimmed to the commit-routing line
- `skills/kermit/SKILL.md`, `skills/kermit/pref.json`: Removed — `release_guard` pref key
- `install.sh`, `bin/kermit.js`: Changed — no longer ship a `hooks/` dir; Codex snippet is one line
- `.claude/settings.json`: Removed — merge-guard hook entry
- `README.md`, `SECURITY.md`, `llms.txt`: Changed — guard docs, FAQ entry and hook references removed

### [38] — First-time setup offers one-step defaults and resumes your command; release notes get shorter and lead with breaking changes

- `skills/kermit/refs/protocol-init.md`: Added — "defaults or customise" first step (new `CHANGELOG.md`, flash mode) sharing one default-settings block with the non-interactive bootstrap; a Finish section resumes the requested mode after setup, and only `--init` exits
- `skills/kermit/SKILL.md`: Changed — mode check states that setup continues into the requested mode
- `README.md`: Changed — documents the new first question and continue-after-setup behaviour
- `skills/kermit/refs/template-release.md`: Changed — Breaking section moves first, bullets capped at one sentence of 20 words, blank-line spacing rule, exemplar shortened
- `skills/kermit/refs/protocol-release.md`: Changed — rewrite step uses the new order and word limit; Highlight leads with any breaking change

## 2026-08-07

### [37] — README header now announces v3.1.0 to existing users

- `README.md`: Added — mkpub release blurb (GitHub NOTE alert) at the bottom of the header: one-line title, what v3.1.0 changes for current installs, update command and release-notes link

### [36] — kermit now runs on Codex: harness-neutral gates and a subagent worker contract

- `skills/kermit/SKILL.md`: Added — harness resolution (`HARNESS` / `KERMIT_DIR` / `INTERACTIVE`), the `GATE(question, options, default)` contract, and the `kermit-result` closing block every mode now emits
- `skills/kermit/refs/protocol-*.md`, `changelog-*.md`: Changed — every `AskUserQuestion` site rewritten as `GATE(...)` with per-site non-interactive defaults; `.claude/kermit/` paths generalised to `$KERMIT_DIR`; push/publish steps tolerate no-network sandboxes (`pushed: failed` is a handled outcome)
- `skills/kermit/refs/protocol-init.md`: Added — zero-question bootstrap so non-interactive runs on uninitialized repos write default prefs instead of interviewing; merge-to-main guard now branches per harness
- `skills/kermit/refs/protocol-subagent.md`: Added — worker contract for orchestrators (preconditions, `kermit-result` shape, handled failure outcomes, AGENTS.md snippet)
- `skills/kermit/agents/`: Added — `openai.yaml` Codex skill declaration and `kermit-agent.toml` ready-to-copy subagent role
- `install.sh`, `bin/kermit.js`: Changed — `--codex` / `--all` install targets shipping the same skill body to `~/.agents/skills/kermit`
- `README.md`, `llms.txt`, `SECURITY.md`: Changed — Codex install/usage docs and the non-interactive auto-gate policy (applies to Codex subagents and headless `claude -p` alike)
- `.github/workflows/ci.yml`: Changed — existence and install-sync checks for the Codex adapter files

## 2026-07-17

### [35] — The README's default-flow walkthrough now opens with the kermit mark

- `README.md`: Changed — move the kermit mark from the top block down into a centred header for the default-flow section, so the flow diagram is introduced by the mark rather than the page repeating it up top
  - Removed — the Linear/Notion changelog comparison from the release-notes copy

### [34] — BREAKING: installing kermit now ships 88K instead of 14MB, and `/log-it` becomes `/kermit --changelog-sync`

- `skills/kermit/`: Changed — the skill body (SKILL.md, refs/, hooks/, pref.json, state.json) moves under a dedicated skill dir, so `npx skills add` and both installers copy only the skill (88K) instead of the whole repo, 13.7MB demo GIF included
- `skills/kermit/refs/protocol-changelog-sync.md`: Added — log-it's backfill protocol, now reached via `--changelog-sync`
  - reuses the pref/state values already read at mode-check rather than re-reading both files
  - honours `gate_mode` like every other mode, so `flash`/`auto` write without asking
- `skills/kermit/SKILL.md`: Changed — add `--changelog-sync` to the usage line, natural-language routing and protocol dispatch; four protocol modes now
- `.claude/skills/log-it/`: Removed — the standalone skill, and with it a byte-identical duplicate of `changelog-protocol.md`; the format doc is now a single source of truth
- `skills/kermit/refs/protocol-release.md`: Added — the release commit and GitHub publish steps, with an `auto_publish` column in the gate table
- `skills/kermit/refs/protocol-commit.md`: Changed — point the manual-commit tips at `/kermit --changelog-sync`
- `skills/kermit/refs/protocol-init.md`: Changed — renamed from `init.md` to match the `protocol-*` convention
- `skills/kermit/refs/changelog-reset.md`: Changed — refer to `--changelog-sync` for changelog path resolution
- `install.sh`: Changed — fetch everything under `skills/kermit/`, and add `protocol-changelog-sync.md` to the REFS array
- `install.ps1`: Removed — `npx skills add ndisisnd/kermit -g` installs on Windows without a PowerShell script
- `bin/kermit.js`: Changed — copy from `skills/kermit/` rather than the repo root
- `package.json`: Changed — `files` narrows to `["bin/", "skills/"]`
- `.github/workflows/ci.yml`: Changed — resolve SKILL.md's refs from the skill dir, and add a check that install.sh's REFS array matches `skills/kermit/refs/` on disk
- `.claude/settings.json`: Changed — point the merge guard at its new path
- `README.md`: Changed — figlet header, badges, a mermaid diagram of the default commit flow, new "How to update" and FAQ sections, and `npx skills add` as the cross-platform install
- `SECURITY.md`: Added — private vulnerability reporting via GitHub advisories, plus scope and supported versions
- `llms.txt`: Added — an index of the repo's entry points for agents
- `LICENSE.md`: Changed — renamed from `LICENSE`

## 2026-07-14

### [33] — Merge reminder no longer misfires on quoted text or wrapped git commands

- `hooks/kermit-merge-guard.sh`: parse the command with a real tokenizer (split on shell operators, treat quoted strings as single tokens) instead of substring matching — so trigger words inside a commit message or an `echo` no longer fire the reminder; tolerate a `rtk`/`sudo`/env wrapper before `git`/`gh`; and fix a macOS bash 3.2 parser error by signalling the verdict through the script's exit code rather than a heredoc inside `$(...)`

### [32] — Release reminder only fires on real merges to protected branches

- `hooks/kermit-merge-guard.sh`: fire only when a branch merges into `main`/`master`/`production` — a local `git merge` on one of those branches, a `gh pr merge`, or a push with an explicit `:main`/`:master`/`:production` refspec; a plain `git push` (even from a protected branch) no longer triggers the release reminder

### [31] — Changelog groups its entries by date

- `refs/changelog-protocol.md`: regroup the format — entries now sit as `### [N]` under `## <date>` section headers, same-day commits share one date, and the defunct `## v` version markers are dropped
- `refs/protocol-commit.md`: write each new entry under today's `## <date>` section (opening one if the day is new)
- `refs/changelog-reset.md`: normalise an existing changelog into the dated/grouped layout
- `refs/protocol-release.md`: scan `### [N]` entries when collecting unreleased changes
- `SKILL.md`: update the `--changelog-reset` description to the grouped format
- `CHANGELOG.md`: reformat every entry into dated groups
- `.claude/skills/log-it/SKILL.md`: write grouped-by-date entries to match kermit
- `.claude/skills/log-it/refs/changelog-protocol.md`: sync the format doc (kept byte-identical)
- `RELEASES.md`: add the v2.0.0 user-facing release notes for the previous release

### [30] — BREAKING: user-facing release notes replace the GitHub release/deploy workflows

- `refs/protocol-release.md`: add — the `--release` mode writes user-facing release notes to `RELEASES.md`, grouped by type with a highlight, bounded by `last_released_number` in state
- `refs/template-release.md`: add — Linear/Notion-style release-notes template (highlight + New/Improved/Fixed/Security/Breaking/Deprecated)
- `RELEASES.md`: add — inaugural user-facing release notes (v1.0.0)
- `hooks/kermit-merge-guard.sh`: add — PreToolUse hook that nudges for release notes on a merge/push to `main`
- `SKILL.md`: make `--release` a dispatched mode (sibling of `--pr`); remove `--workflows`/`--deploy`; swap the `workflows` pref for `release_guard`; add `last_released_number` to state
- `refs/protocol-commit.md`: remove step 7 (trigger a workflow) — the commit flow now ends at push
- `refs/init.md`: scaffold `RELEASES.md`, offer an inaugural note, install the merge-guard; drop workflow setup
- `pref.json`, `state.json`: replace the `workflows` object with `release_guard`; seed `last_released_number`
- `.claude/settings.json`: wire the merge-guard as a PreToolUse hook
- `.github/workflows/release.yml`, `.github/workflows/deploy.yml`: Removed — GitHub release/deploy workflows dropped (to be re-planned later)
- `refs/workflows/`: Removed — workflow scaffolding templates dropped
- `install.sh`, `install.ps1`, `bin/kermit.js`, `package.json`: ship the `hooks/` dir; drop `refs/workflows/` handling
- `README.md`: document release notes + the merge-guard; remove the Releases & Deployments section and the workflow flags

## 2026-07-13

### [29] — README flags reference is easier to scan

- `README.md`: split the flags reference into "General flags" and "Workflow-related flags" tables, with rows sorted alphabetically

### [28] — README now documents opening pull requests with kermit

- `README.md`: document PR mode — add the `--pr` and `--workflows` rows to the flags table, a dedicated "Pull requests" section, natural-language PR routing, and "pull requests" to the feature tagline

### [27] — Kermit runs no longer leave a dirty working tree

- `pref.json`: drop the volatile fields — now stable, committable config only
- `state.json`: new git-ignored template holding `last_logged_commit`, `last_number`, `backfill`
- `SKILL.md`: read/cache both files at mode-check; add legacy migration that auto-splits old prefs and git-ignores the state file
- `refs/protocol-commit.md`: read `last_number` from state; write state after the commit (also fixes `last_logged_commit` recording the previous HEAD)
- `refs/init.md`: write config and state separately at init; seed `.gitignore` with the state file
- `refs/changelog-protocol.md`: point numbering at `state.json`
- `refs/changelog-reset.md`: write `last_number` to `state.json`
- `.claude/skills/log-it/SKILL.md`: read/write `last_logged_commit` and `last_number` via `state.json`, with legacy fallback
- `.claude/skills/log-it/refs/changelog-protocol.md`: point numbering at `state.json`
- `install.sh`: sync the `REFS` list (was missing `protocol-commit.md`/`protocol-pr.md`); wipe the skill dir before reinstall; ship `state.json`
- `bin/kermit.js`: wipe the whole dest dir before copy; ship `state.json`
- `.gitignore`: ignore `.claude/kermit/state.json`

### [26] — Leaner commit and PR protocols — lower per-run token cost, unchanged behavior

- `refs/protocol-commit.md`: condense the top notes and step-1 rationale; all emitted strings, commands, and gate-table cells preserved
- `refs/protocol-pr.md`: condense the batch/caching note; behavior unchanged

### [25] — Leaner kermit SKILL.md — lower per-run token cost, unchanged behavior

- `SKILL.md`: condense the natural-language routing note, flag bullets, and mode-check prose; all routing/dispatch behavior preserved (verified against the trim benchmark)

### [24] — Open and update pull requests straight from kermit

- `refs/protocol-pr.md`: add — the PR protocol; gathers branch state, ensures the branch is pushed, drafts a title and a four-section body (Summary / Why this is being made / Specific changes / Additional information), gates it, then creates or updates the PR via `gh`; reuses `gate_mode` and honours a user-named base branch
- `SKILL.md`: add the `--pr` flag, route natural-language PR requests ("make a PR", "open a pull request to `<base>`") through it, register the ref, dispatch `--pr` to the PR protocol, and add PR rows to Inputs/Outputs
- `refs/init.md`: point the end-of-init handoff at the Protocol dispatch (honouring `--pr`) instead of the removed "step 1"

### [23] — Split the commit flow into its own ref to make room for a PR mode

- `SKILL.md`: replace the inlined protocol with a two-mode overview and a Protocol dispatch that reads the selected mode's ref; keep the mode-check dispatcher inline; register `refs/protocol-commit.md`
- `refs/protocol-commit.md`: add — holds the extracted commit protocol (general rule, gate resolution, steps 1–7)

## 2026-07-06

### [22] — Show kermit in action with a demo GIF in the README

- `README.md`: embed `asset/kermit_demo_1.gif` demo and resize the readme image to 240px
- `asset/kermit_demo_1.gif`: add demo animation
- `.gitignore`: ignore `.DS_Store`

### [21] — Rewrite README with quickstart and restructured sections

- `README.md`: replace install/usage sections with a "Get started in 30 seconds" flow, reorder docs, add License/Acknowledgements

### [20] — Batch pref reads and require reuse across steps

- `SKILL.md`: add a general protocol rule — batch independent Bash calls into one round trip, and reuse `.claude/kermit/pref.json` values already read at the mode-check step instead of re-reading the file in step 5
- `README.md`: trim the intro copy to a tighter one-line pitch

### [19] — Consolidate gate booleans into a single gate_mode

- `SKILL.md`: replace `auto_approve`/`auto_commit`/`auto_merge` checks with a `gate_mode`-derived resolution (`full`/`auto`/`flash`/`commit-only`) covering steps 3, 4 and 6, plus a `push_enabled` flag; merge rtk detection into the diff-read step; defer the `gh auth status` check from step 1 to step 7 so it's never paid for on commits that don't trigger a workflow
- `refs/init.md`: ask one `gate_mode` question during `--init` instead of three separate yes/no prompts
- `pref.json`: store `gate_mode` instead of the three `auto_*` booleans
- `.claude/skills/log-it/SKILL.md`: bump model to `sonnet`
- `.gitignore`: ignore `improve/`
- `README.md`: add header banner and tagline

### [18] — Turn on Release/Deploy workflows later with `--workflows`

- `SKILL.md`: add a `--workflows` flag (invoke line + Usage) and a mode-check branch that runs `refs/init.md` step 3 standalone — enable workflows and scaffold missing `release.yml`/`deploy.yml`, merging just the `workflows` object into pref — so you can opt in after declining at `--init`; the commit flow never re-prompts on its own
- `refs/init.md`: note on step 3 that a standalone `--workflows` run merges only the `workflows` object and skips the full-pref write

### [17] — Leaner CI: skip doc-only runs and cancel superseded ones

- `.github/workflows/ci.yml`: add a `paths` filter so CI runs only when `install.sh`, `package.json`, `SKILL.md`, `refs/**`, or the workflows change (doc-only commits no longer trigger it); add `concurrency` to cancel an in-progress run when a newer commit is pushed

### [16] — Keep AI attribution off your commits

- `SKILL.md`: step 2 now forbids AI co-authorship/attribution trailers (`Co-Authored-By: <AI>`, `Generated with …`) in commit messages, and strips them on revision

### [15] — kermit v2: workflow orchestration, numbered changelogs, and a changelog reset

- `SKILL.md`: add `--release`/`--deploy` flags, a `--changelog-reset` mode check, a `gh` preflight, per-commit `## [N]` numbering in step 5, and a step 7 "trigger a workflow?" gate
- `refs/changelog-protocol.md`: switch entries to `## [N] — summary` with a Numbering section; note `## v` version markers are unnumbered
  - `.claude/skills/log-it/refs/changelog-protocol.md`: mirror the format (kept byte-identical)
- `refs/changelog-reset.md`: Added — protocol to renumber/normalise an existing changelog (backup + diff + approval, idempotent)
- `refs/init.md`: seed `changelog.last_number`; add a workflow-setup step that can scaffold `release.yml`/`deploy.yml` into a repo
- `.github/workflows/release.yml`: extract release notes as every entry since the last `## v` marker, insert a version marker on release, add concurrency + an empty-notes guard
- `.github/workflows/deploy.yml`: Added — environment-gated Deploy workflow; command from the target repo (`deploy:<env>` / `DEPLOY_CMD` / no-op)
- `refs/workflows/release.yml`, `refs/workflows/deploy.yml`: Added — scaffolding templates shipped for `--init`
- `.claude/skills/log-it/SKILL.md`: write one numbered entry per commit (no more date grouping)
- `pref.json`: add `changelog.last_number` and a `workflows` config object
- `install.sh`, `install.ps1`, `bin/kermit.js`: ship the `refs/workflows/` subdir (recurse in the Node installer)
- `README.md`: document the flags, numbered changelog, and Releases & Deployments
- `.gitignore`: ignore `*.bak` (changelog-reset backups)
- `CHANGELOG.md`: renumber existing entries `[1]`–`[14]` to the new convention

### [14] — Automated releases — CI guards every PR and one click ships kermit to npm

- `.github/workflows/ci.yml`: Added — lint `install.sh` with shellcheck, assert every path in package.json `files` exists, and verify all `refs/*.md` pointers in SKILL.md resolve
- `.github/workflows/release.yml`: Added — manual-dispatch release; bump version, publish to npm with provenance, push commit + tag, and cut a GitHub Release with notes from the top CHANGELOG entry
- `bin/kermit.js`: wipe the destination `refs/` dir before copying so files dropped in an upgrade don't linger

### [13] — Cheaper to run — kermit loads ~70% fewer tokens per commit, and reinstalls stay clean

- `SKILL.md`: replace the one-time `--init` block with a pointer to `refs/init.md`, so the init protocol only loads on `--init`
  - drop the inline commit-format restatement (kept solely in step 2) and the inline changelog-format restatement
  - defer reading `refs/changelog-protocol.md` to step 5, and only when no custom protocol is set
- `refs/init.md`: Added — full `--init` bootstrap protocol extracted verbatim from SKILL.md
- `refs/commit-protocol.md`: Removed — the commit format now lives only in SKILL.md step 2
- `refs/changelog-protocol.md`: trim the redundant writing-rules section and two of three exemplars
- `.claude/skills/log-it/SKILL.md`: strip the inline changelog format; defer to `refs/changelog-protocol.md`
- `.claude/skills/log-it/refs/changelog-protocol.md`: sync the trimmed copy (kept byte-identical)
- `install.sh`: swap `commit-protocol.md` for `init.md` in the ref list; wipe `refs/` before copying so dropped files don't linger
- `install.ps1`: mirror the ref-list change and the `refs/` prune for Windows
- `.gitignore`: ignore the local `kermit-v1.md` plan

## 2026-07-04

### [12] — One-line install — no git clone, just curl the script

- `install.sh`: fetch `SKILL.md`, `refs/*`, and `pref.json` from raw GitHub when run standalone (`curl … | bash`), falling back to local copies when run from a checkout
- `install.ps1`: mirror the download/local logic for Windows via `Invoke-WebRequest`
- `README.md`: replace both `git clone` install blocks with `curl … | bash` (macOS/Linux) and `irm … | iex` (Windows) one-liners

### [11] — Guide users straight into setup after installing

- `install.sh`: after copying files, print a one-line summary of what kermit does, prompt the user to run `/kermit --init` in any local repo, note they can tailor the installed `SKILL.md`, then a magenta `Thank you JC ❤️`
- `install.ps1`: mirror the post-install guidance, colouring the thank-you line with `Write-Host -ForegroundColor Magenta`
- `bin/kermit.js`: mirror the post-install guidance with an ANSI-magenta thank-you line
- `README.md`: tidy trailing newline in the Requirements section

### [10] — Fix broken manual-install clone URL so the installer actually runs

- `README.md`: correct the git clone owner from `andychan` to `ndisisnd` in both the macOS/Linux and Windows install blocks, so the clone no longer 404s and the cascade of downstream errors (`cd`, `chmod`, `./install.sh` all failing) is resolved

## 2026-07-03

### [9] — Keep changelog settings together and seed them on install

- `pref.json`: nest changelog settings under a `changelog` object (`path` + `protocol`); add `last_logged_commit`
- `SKILL.md`: init write template now records `changelog.path` alongside `changelog.protocol`
- `install.sh`: copy the `pref.json` template into the installed skill dir
- `install.ps1`: copy the `pref.json` template into the installed skill dir
- `bin/kermit.js`: copy the `pref.json` template on npm install
- `package.json`: add `pref.json` to the published `files` list

### [8] — Let teams write changelogs their own way, with clearer default entries

- `refs/changelog-protocol.md`: rewrite the entry format — summary is now a `##` heading stating the product goal (surfacing breaking/large changes), date on its own line, one bullet per touched file with sub-points
  - replace exemplars with feature, bug-fix+security, and breaking-change samples
- `.claude/skills/log-it/refs/changelog-protocol.md`: mirror the rewritten protocol
- `SKILL.md`: add a third init option to customise how the changelog is written (describe-it or interview), persist the format under `changelog.protocol` in pref.json, and read it when writing entries
- `.claude/skills/log-it/SKILL.md`: read `changelog.path` and `changelog.protocol` from pref.json when locating the file and writing entries

## 2026-06-28

### [7] — Keep local pref.json out of the repository

- Changed: `.gitignore` — add `.claude/kermit/pref.json` entry
- Removed: `.claude/kermit/pref.json` — untracked from git

### [6] — --init re-runs the full init block instead of a one-liner shortcut

- Changed: `SKILL.md` — `--init` now triggers the full init block; removed the old one-liner shortcut path; clarified that `--init` ends after pref write rather than continuing to step 1
- Changed: `.claude/kermit/pref.json` — update `last_logged_commit` to latest HEAD SHA

### [5] — Add automation preferences: auto-approve, auto-commit, auto-merge

- Changed: `SKILL.md` — init flow asks three sequential AskUserQuestion calls for automation prefs; steps 3, 4, 6 short-circuit when the corresponding flag is `true`
- Changed: `pref.json` — add `auto_approve`, `auto_commit`, `auto_merge` fields (null default) to the template
- Changed: `.claude/kermit/pref.json` — add `auto_approve`, `auto_commit`, `auto_merge` fields to the live pref file

## 2026-06-08

### [4] — Fix the GitHub repository URL in package.json

- Changed: `package.json` — correct repo URL from andychan to ndisisnd
- Changed: `.claude/kermit/pref.json` — add `last_logged_commit` field for log-it integration

### [3] — Add the log-it skill to sync missed changelog entries

- Added: `.claude/skills/log-it/SKILL.md` — the `log-it` skill; detects commits not yet in the changelog by comparing git history against the last logged SHA or date entry, then prompts to write the missing entries
- Added: `.claude/skills/log-it/refs/changelog-protocol.md` — changelog entry format reference used by `log-it` at runtime
- Changed: `SKILL.md` — adds `/log-it` reminder tip after message approval and on manual commit exit; writes `last_logged_commit` to `pref.json` after each changelog update

### [2] — Publish kermit as the kermit-msg npm package

- Added: `package.json` — npm package manifest (`kermit-msg`) with bin entry, file list, and keywords
- Added: `bin/kermit.js` — Node installer that copies `SKILL.md` and `refs/` into `~/.claude/skills/kermit/`
- Added: `LICENSE` — MIT license
- Added: `asset/readme.jpg` — hero image for README
- Changed: `README.md` — rewritten with npm/npx install path, visual header, and step-by-step how-it-works
- Changed: `SKILL.md` — adds init check block covering changelog setup, backfill, and pref.json persistence
- Changed: `.gitignore` — adds `node_modules/` exclusion
- Added: `pref.json` — root-level preference template

## 2026-06-07

### [1] — Make kermit distributable with install scripts and docs

- Added: `install.sh` (macOS/Linux) and `install.ps1` (Windows) to copy skill files into `~/.claude/skills/kermit/`
- Added: `README.md` with full install, usage, and requirements docs
- Added: `refs/changelog-protocol.md` — changelog format spec with exemplars for the skill to reference at runtime
- Changed: SKILL.md adds a `refs` declaration, tightens commit format spec (type/scope/emoji, rtk fallback, BREAKING CHANGE footer)
