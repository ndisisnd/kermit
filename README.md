<div align="center"><pre>
██╗  ██╗███████╗██████╗ ███╗   ███╗██╗████████╗
██║ ██╔╝██╔════╝██╔══██╗████╗ ████║██║╚══██╔══╝
█████╔╝ █████╗  ██████╔╝██╔████╔██║██║   ██║   
██╔═██╗ ██╔══╝  ██╔══██╗██║╚██╔╝██║██║   ██║   
██║  ██╗███████╗██║  ██║██║ ╚═╝ ██║██║   ██║   
╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝╚═╝   ╚═╝   
</pre></div>

<div align="center">

### Commit good code, but what about good committing?

<sub>A lightweight, opinionated commit style for Claude Code: conventional commits with emoji, a plain-English summary for people, technical detail for agents, and a matching changelog entry.</sub>

<br />

<img width="300" src="./asset/readme.jpg">

<br />

</div>
<br />

<p align="center">
  <a href="LICENSE.md"><img alt="license" src="https://badgen.net/badge/license/MIT/blue"></a>
  <a href="https://github.com/ndisisnd/kermit/stargazers"><img alt="stars" src="https://badgen.net/github/stars/ndisisnd/kermit"></a>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#set-up">Set up a repo</a> ·
  <a href="#example">Example</a> ·
  <a href="#upgrading">Upgrading from v3</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="llms.txt">llms.txt</a>
</p>

<div align="center">

<sub>Agents landing here: start with <a href="./llms.txt">llms.txt</a>.</sub>

</div>

---

## What kermit is, and why

kermit is a **commit style rule**, not a commit tool. It decides only how a commit *reads*.

- Every commit gets a message in one consistent shape.
- Every commit adds a matching entry to `CHANGELOG.md`, in the same commit.
- That's all it does. It never asks questions, never pushes and never opens pull requests.

Why a rule instead of a tool:

- **Your own setup already decides the rest.** When to commit, how work is reviewed and how it ships belong to your harness (the scripts, agents and habits you already use). kermit stays out of the way.
- **Commits are read by two audiences.** People want to know what changed and why. Agents want exact files and behaviour. kermit writes both, so neither has to dig through the diff.
- **Commits should point back to the plan.** If you work from a spec or PRD (a product requirements document), each commit says which part of it the change delivers.

<a id="install"></a>

## Install

kermit runs on **Claude Code**. On macOS or Linux, paste this into a terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/ndisisnd/kermit/main/install.sh | bash
```

Or clone the repo and run the installer yourself:

```bash
git clone https://github.com/ndisisnd/kermit.git
cd kermit
./install.sh
```

The skill lands in `~/.claude/skills/kermit`.

**To update**, run the installer again. It replaces the old copy, so retired files don't linger.

<a id="set-up"></a>

## Set up a repo

Run this once in each repo, inside Claude Code:

```
/kermit --init
```

It asks no questions. It:

- creates `CHANGELOG.md` if the repo doesn't have one (an existing one is never overwritten);
- adds a short kermit section to `CLAUDE.md`, and to `AGENTS.md` if the repo already has one;
- removes leftovers from kermit v3, if there are any.

It doesn't commit. The changes are left for you to review and commit. Running it again changes nothing.

### What happens after that

The section added to `CLAUDE.md` is a **standing instruction**. It tells any agent working in the repo to follow kermit whenever it commits. That's why every commit follows kermit from then on, whichever agent makes it. No hooks are involved.

You can also commit on demand:

```
/kermit
```

This commits whatever is staged, in kermit style, with the changelog entry included. It never pushes and never asks. If nothing is staged, it tells you and stops.

<a id="example"></a>

## What a commit looks like

Each commit and changelog entry has **two layers**:

- **Plain English, for people:** one or two sentences on what someone can now do, and why. No file names or code terms.
- **Technical, for agents:** one bullet per changed file, with exact names, changed behaviour, required settings and follow-ups.

The commit message:

```
✨ feat(auth): add sign in with google

People can now sign up and log in with their Google account instead of creating a
password — the first part of PRD-12's faster sign-up goal. Apple sign-in follows.

Technical:
- src/auth/google.ts — add OAuth2 login flow; store the session token in an HTTP-only cookie
- src/pages/login.tsx — add the "Sign in with Google" button
- Follow-up: set GOOGLE_CLIENT_ID in every environment before deploying

Spec: PRD-12 (features/planned/prd-12-google-sign-in/prd.md)
```

The matching changelog entry, added in the same commit:

```
## 2026-06-07

### [18] — Sign up and log in with Google, no password needed

People can now sign up and log in with their Google account instead of creating a
password — the first part of PRD-12's faster sign-up goal. Apple sign-in follows.

Spec: PRD-12 (features/planned/prd-12-google-sign-in/prd.md)

- `src/auth/google.ts`: add OAuth2 login flow
  - store the session token in an HTTP-only cookie
- `src/pages/login.tsx`: add the "Sign in with Google" button
- Follow-up: set `GOOGLE_CLIENT_ID` in every environment before deploying
```

The rules behind it:

- **Subject line:** [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) with an emoji prefix, such as ✨ `feat`, 🐛 `fix` or 📝 `docs`.
- **Changelog numbering:** entries are numbered `### [N]` and grouped under a `## YYYY-MM-DD` heading per day. kermit works out the next number from the changelog itself, so there's no counter file to keep in sync.
- **Breaking changes:** marked with `!` in the subject and a `BREAKING-CHANGE:` footer. The plain-English layer says it too, so people don't miss it.
- **No AI co-author lines.** kermit never adds `Co-Authored-By` or "Generated with" lines. The commit is yours.

## How specs are linked

Before writing, kermit looks for the spec or PRD the change belongs to. It checks in this order and stops at the first hit:

1. A spec named in the current session, by you or by your harness.
2. A spec file that is part of the commit itself.
3. A spec ID in the branch name, such as `feat/prd-12-google-sign-in`.
4. Nothing found: kermit writes its own plain-English summary from the change.

When it finds a spec:

- The plain-English summary is drawn from the spec's goal, not invented.
- It says which part of the spec this commit delivers. It never claims the whole feature.
- The commit ends with a `Spec:` line giving a stable ID and the file's path. The changelog entry carries the same line.

The ID matters because spec files tend to move, for example from "planned" to "done". The ID still finds it.

## How it fits your own harness

kermit deliberately does very little, so it can sit inside whatever you already use.

- **Your harness decides when to commit.** kermit only shapes the message and the changelog entry.
- **Your harness decides how things ship.** Pushing, pull requests, reviews and merges are not kermit's job.
- **Any agent can follow it.** The standing instruction lives in `CLAUDE.md` (and `AGENTS.md`), so agents your harness starts pick it up too.
- **The changelog doubles as context.** Its technical layer gives future agents a quick, file-level history of the repo.

<a id="upgrading"></a>

## Upgrading from v3

v4 is a breaking change. kermit v3 was a full commit tool, with approval prompts, pushing, pull requests, release notes and Codex support. v4 keeps only the commit style.

To upgrade:

1. Re-run the installer (see [Install](#install)).
2. Run `/kermit --init` in each repo that used v3.

The second step cleans up the old setup. It removes the old settings folder (`.claude/kermit/`), its lines in `.gitignore`, and the old kermit hooks in `.claude/settings.json`. As always, it doesn't commit.

What's gone:

- The old flags: `--pr`, `--release`, `--changelog-sync` and `--changelog-reset`.
- Approval prompts and automatic pushing.
- Codex support and the npm package (`kermit-msg`). Install with `install.sh` only.
- Release notes. `RELEASES.md` is kept in this repo as history up to v3.3.0. Versions are now recorded as git tags.

<a id="faq"></a>

## FAQ

**Will kermit push or open pull requests?**
No. It only writes the commit message and changelog entry, and commits when you run `/kermit`. Pushing and merging are up to you or your harness.

**Will kermit ask me anything?**
No. Neither `/kermit` nor `/kermit --init` asks questions.

**I already have a changelog. Will it be overwritten?**
No. `--init` only creates `CHANGELOG.md` if it's missing. New entries are added at the top of your existing file.

**Do I need to use specs or PRDs?**
No. Without one, kermit writes its own plain-English summary and leaves out the `Spec:` line.

**Do I need the GitHub CLI?**
No. kermit only uses plain git.

**Does it work on Codex or other agents?**
kermit is installed and supported on Claude Code only. Because the standing instruction is also added to `AGENTS.md` when a repo has one, other agents that read that file are told to follow the same style.

## License

[MIT](LICENSE.md)

## Acknowledgements

- [rtk](https://github.com/rtk-ai/rtk) for token-optimized git commands. Saves lots of tokens
- [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for the open-sourced scaffold of commit messages

---

Dedicated to JC 🍙, who writes more commits than anyone I know.
