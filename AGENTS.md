# BeautyProof agent instructions

Next.js 16 App Router prototype deployed to Cloudflare Workers through OpenNext. `CLAUDE.md` imports this file, so edit shared rules here.
Read `docs/ai/workspace.md` for branch state, last check results and the next step.

## Work

- Use npm and the committed lockfile. Do not add another package manager or a root runtime pin (`.nvmrc`, `engines`), because hosted builds may read it.
- `bash scripts/agent-setup.sh` installs dependencies. `bash scripts/agent-check.sh` runs the credential-free checks and reports every failure.
- Tailwind scans tracked text files, notes included, so a word that matches a utility name can add a rule to the production CSS. Compare the built CSS after editing notes.
- Use one branch per task and one writer per branch. Keep existing branches, including `backup/*`.
- Keep the generated report ignore rule anchored as `/coverage/`; source folders named `coverage` must remain tracked.
- Browser checks use Edge on Windows and Chromium elsewhere. Install the matching binary with `npx playwright install chromium` (or `msedge`), then run `npm run test:e2e`. `BEAUTYPROOF_BROWSER` can select `chromium`, `chrome` or `msedge`.
- An environment with a preinstalled browser may set `BEAUTYPROOF_BROWSER_EXECUTABLE` to its absolute executable path. Keep machine-specific paths out of committed configuration.

## Boundaries

- The repository is public. Never commit credentials, face images, session data or private business context.
- Do not run `deploy:cloudflare`, `upload:cloudflare`, Supabase migrations or `check:persistence` without the owner's explicit approval. The last one reads the configured live database.
- A push or merge may trigger a hosted build if Cloudflare is connected to this repository. Check before pushing application changes.
- Do not call the live YouCam API in checks. It is paid and processes face images. Use the simulated fixtures.
- Keep synthetic, cached and live evidence labeled as such, and keep the cosmetic, non-medical wording.

<!-- BEGIN:nextjs-agent-rules -->

## This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

<!-- BEGIN:nextjs-agent-upgrade -->

## Next.js upgrade reminders

Upgrade reminders emitted by this project's installed Next.js CLI during `next dev` or `next build` are part of the `experimental.agentUpgrade` workflow. Follow these reminders' instructions while respecting user instructions declining upgrades.

<!-- END:nextjs-agent-upgrade -->
