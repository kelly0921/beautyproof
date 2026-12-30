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
