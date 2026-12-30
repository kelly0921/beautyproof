# Agent workspace notes

Shared by Claude and Codex. Written for the 2026-12-29 (America/Chicago) workspace migration.
This repository is public: keep credentials, face images, session data and private business context out of it.

## Migration plan (recorded before any other edit)

1. Base the work on `main` at `fbaf74c6dfc03deceeb2337c456b9fb404630dbc` and leave every other branch alone.
2. Add a short `AGENTS.md`, a `CLAUDE.md` that imports it, and these notes. No agent instructions existed before.
3. Add `scripts/agent-setup.sh` (frozen install) and `scripts/agent-check.sh` (existing npm checks, no credentials).
4. Change nothing in the app, `package.json`, `package-lock.json`, `wrangler.jsonc`, migrations or hosting settings, and add no root runtime pin.
5. Run the checks and a local serving test, then record the observed results here. Baseline failures are documented, not fixed.

## Research

- [Claude Code best practices](https://code.claude.com/docs/en/best-practices): keep shared instructions short and give the agent a check it can run.
- [Claude Code issue 995](https://github.com/anthropics/claude-code/issues/995): community practice on workspace notes (read by the operator).
- [`npm ci`](https://docs.npmjs.com/cli/v11/commands/npm-ci/): installs exactly what the lockfile records (read by the operator).
- [Next.js CI build caching](https://nextjs.org/docs/app/guides/ci-build-caching): `.next/cache` only speeds up builds, so a cold build is a valid check.
- [OpenNext Cloudflare CLI](https://opennext.js.org/cloudflare/cli) and [Workers Builds branches](https://developers.cloudflare.com/workers/ci-cd/builds/build-branches/): `build` is local, while a push can build or deploy if the repository is connected.

## Source and branches

Compared on 2026-12-29 America/Chicago.

| Branch | Head | State |
| --- | --- | --- |
| `main` | `fbaf74c6dfc03deceeb2337c456b9fb404630dbc` | Canonical source; base of this migration |
| `backup/ai-workspace-2026-12-29` | `fbaf74c6dfc03deceeb2337c456b9fb404630dbc` | Identical to `main` |
| `codex/proof-campaign-provenance` | `2cbeeb4b93bc1fc8e656cd6162a780ff0e09272a` | Fully contained in `main`, with no file differences; keep it |

There is no `backup/local-2026-11-23` branch, and this project was not in the November 23 list of 12 local snapshots.
The hackathon build is recorded as complete, with no new feature work planned.

## Check results

**Current continuation:** the [baseline follow-up](baseline-followup-2026-12-29.md) restores the missing aggregate route, fixes the calendar-dependent test, patches dependencies and adds hosted CI. All 41 unit/integration tests, types, lint, seed, production build, local serving and dry Worker bundle now pass; full dependency audit is clear. Cloudflare Settings > Builds was subsequently checked and has no Git repository connected. The rows below preserve the original migration evidence.

Run on 2026-12-30 UTC on a Linux cloud machine with Node 22.24.0, npm 10.9.9, no credentials and no `.env.local`.

| Command | Result on unmodified app code |
| --- | --- |
| `bash scripts/agent-setup.sh` | Pass |
| `npm run lint` | Pass |
| `npm run typecheck` | **Fail**: missing coverage route (below) |
| `npm test` | **Fail**: 35 of 36 tests pass and one test file cannot load (below) |
| `npm run seed` | Pass, 32 synthetic receipts |
| `npm run build`, `npm run cf:dry-run` | **Fail**: compiles, then stops at the same type error |
| Local serving (`next dev`) | Pass: health reports memory persistence; `/demo`, `/app`, `/app/data-sources`, `/proof-map` and `/brand/campaigns` return 200 |

### Known baseline failures, not fixed here

1. **A source file is missing from Git.** `tests/integration/campaign-flow.test.ts` imports `app/api/proof-campaigns/[id]/coverage/route`, which is in no branch. The `coverage/` rule in `.gitignore` ignores that path, so the file was probably left on the original computer. Any clean clone, including a hosted build of `main`, stops here.
2. **One test depends on the calendar.** `tests/integration/proof-loop.test.ts` expects a 409 before a trial that ends on 2026-08-18. That date has passed, so the route now correctly returns 200.

### Diagnostic in a scratch copy

With only `campaign-flow.test.ts` removed from a throwaway copy, the production build and `npm run cf:dry-run` passed, and all 9 Playwright tests passed in Chrome.
This shows the missing route is the only build blocker found. It is not a pass for the repository itself.

### Limits

- `npm run test:e2e` needs Microsoft Edge and a passing build, so it was not run as written.
- Not tested: Windows, a phone camera, live YouCam, Supabase, or the deployed Worker.
- `npm ci` reported 32 advisories (6 critical). `docs/build-notes.md` recorded zero in August. No packages were upgraded.
- On Windows, run the scripts from Git Bash or WSL. If Git converted them to CRLF, check them out with LF endings.

## Effect on the built app

Tailwind reads these notes when it builds the CSS. In the scratch copy, the only difference from `main` was one unused `display` rule. It comes from the section that `next dev` writes into `AGENTS.md`, and no component uses that class. Keep the generated section, because `next dev` adds it back.

## Hosting

`docs/setup-cloudflare-workers.md` describes a Cloudflare build on every push to `main`. GitHub shows no build checks or Cloudflare comments on recent commits or pull requests, so that connection is unconfirmed.
Check **Workers & Pages > beautyproof > Settings > Build** before merging application changes.

## Continue here

1. `git fetch origin`, then start a new branch from `main`.
2. `bash scripts/agent-setup.sh`, then `bash scripts/agent-check.sh`. All existing groups should now pass; check the current hosted Quality run for browser validation.
3. `npm run dev` and open <http://localhost:3026/demo>. No credentials are needed.
4. The aggregate route is now tracked and the dated test has an explicit clock. Start new work from the reviewed baseline, keeping live APIs, database changes and deployments separate.
