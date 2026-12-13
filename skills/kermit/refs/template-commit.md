# Commit template

One template for both the commit message and its CHANGELOG entry. Write once, use twice.

## Two layers

- **Plain English (for humans):** 1–2 sentences — what a person can now do, and why. No file names or code terms.
- **Technical (for agents):** one bullet per changed file — exact names, changed behaviour, migrations, required settings / env vars, follow-ups.

## Spec linking

Before writing, find the PRD/spec the change belongs to. Check in this order; stop at
the first hit; never ask the user:

1. A spec named in the current session (by the user, or in their harness's task prompt).
2. A spec/PRD/plan file that is part of the commit itself (e.g. `features/**/prd-*.md`,
   `specs/`, `docs/`, `.nxtup/`).
3. A spec ID in the branch name (e.g. `feat/prd-12-google-sign-in` → PRD-12).
4. None found → write your own plain-English summary from the diff; omit the Spec line.

When a spec is found:

- Draw the plain-English summary from the spec's goal; don't invent new wording.
- Say which part of the spec this commit delivers — never claim the whole feature.
- Cite a stable ID plus its path at commit time, since spec files move (planned → done):
  `Spec: PRD-12 (features/planned/prd-12-google-sign-in/prd.md)`. Use the spec's own
  ID/title if it has one, else its file stem.

## Commit message

```
<emoji> <type>[(<scope>)][!]: <description>

<plain-English summary>

Technical:
- <path> — <change>
- Follow-up: <if any>

BREAKING-CHANGE: <what stops working + what to change>
Spec: <ID> (<path>)
```

- Subject ≤72 chars; description lowercase imperative, no trailing period.
- `BREAKING-CHANGE:` only if breaking; `Spec:` only if a spec was found. Keep them
  together as the **final paragraph** (no blank line between) so git reads them as
  trailers (`git log --format='%(trailers)'`).
- Write `BREAKING-CHANGE:` with a hyphen: git only reads the final paragraph as trailers when every line is a valid trailer, and a trailer name can't contain a space, so `BREAKING CHANGE:` hides the `Spec:` line from `git log --format='%(trailers)'`. Conventional Commits accepts the hyphen form as the same thing.
- No AI co-author or attribution trailers, ever.

Type → emoji: ✨ `feat` · 🐛 `fix` · 📝 `docs` · 💄 `style` · ♻️ `refactor` ·
⚡️ `perf` · ✅ `test` · 📦 `build` · 👷 `ci` · 🔧 `chore` · ⏪ `revert`.

## Changelog entry

```
## <YYYY-MM-DD>

### [N] — <plain-English headline; lead with "BREAKING: " if breaking>

<same plain-English summary>

Spec: <ID> (<path>)

- `<path>`: <change>
  - <sub-point if a file has several distinct changes>
```

- `Spec:` line only if a spec was found. Placement and numbering: SKILL.md › Changelog rules.
- Optional: prefix a bullet with Added / Changed / Fixed / Removed / Security / Deprecated.

## Exemplars

### (a) Feature with a spec

PRD-12's goal is faster sign-up; this commit delivers Google sign-in, Apple comes later.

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

### (b) Fix, no spec

```
🐛 fix(cart): keep items when the session refreshes

Shoppers no longer lose their cart when they stay on the site for over an hour.

Technical:
- src/cart/store.ts — reload cart from local storage after a session token refresh
```

### (c) Breaking change

```
♻️ refactor(api)!: rename /users endpoint to /accounts

BREAKING: apps that call the old users address stop working and must switch to the
new accounts address. The rename matches how the product now talks about accounts.

Technical:
- src/api/routes.ts — move GET/POST /users to /accounts; /users now returns 404
- docs/api.md — update endpoint reference

BREAKING-CHANGE: /users is removed; call /accounts with the same payloads
```
