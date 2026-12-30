# Clean checkout baseline follow-up

## Plan recorded before application changes

Base: main at `6650c9d859b5a440238c7399313f1bf02ea14fcc`, isolated branch `fix/clean-checkout-baseline-2026-12-29`. Preserve branches and original content. Cloudflare Settings > Builds was checked read-only: BeautyProof has no Git repository connected, so this repository change does not upload a live release.

1. Reproduce the missing-route and expired-date failures on a frozen install. Capture the dependency audit before updating.
2. Restore `app/api/proof-campaigns/[id]/coverage/route.ts` from the existing repository interface and integration contract, since no original copy is present in Git. Return aggregate campaign evidence through the established API envelope and a missing-campaign 404. Keep individual receipts and images private.
3. Anchor the generated report ignore rule to `/coverage/`, so application source can be committed. Make the dated integration test use an explicit clock with cleanup, preserving the early-completion rejection assertion.
4. Refresh patched compatible dependencies, including the supported Next 16 security release and Vitest 4. Validate the existing test suite before and after the dependency update.
5. Make the existing browser test selectable between Edge and Chromium for portable cloud checks. Add read-only hosted Node 22 CI using pinned official actions, credential-free scripts, a local Cloudflare dry bundle and browser tests. No secrets or deployment steps.
6. Run lint, types, unit/integration tests, synthetic seed, production build, local serving, dry Worker bundle, dependency audit and browser tests. Compare generated CSS around documentation edits. Require hosted CI and current-revision review before merging.

## Research

- [Next Route Handlers](https://nextjs.org/docs/app/api-reference/file-conventions/route) and the installed `node_modules/next/dist/docs/01-app/03-api-reference/03-file-conventions/route.md` specify async route parameters and Web Response methods. Use the established neighboring route patterns.
- [Git ignore patterns](https://git-scm.com/docs/gitignore) explain why a leading slash limits a report ignore rule to the repository root.
- [Vitest date mocking](https://vitest.dev/guide/mocking/dates) uses an explicit system time and restores real timers after each test.
- [Next December security release](https://nextjs.org/blog/december-2026-security-release) and [Vitest 4 migration](https://v4.vitest.dev/guide/migration) guide patched releases, with build/test evidence required.
- [Playwright browsers](https://playwright.dev/docs/browsers) supports Chromium and branded Edge through named projects/channels; browser binaries must match the installed Playwright release.
- [Cloudflare local builds](https://opennext.js.org/cloudflare/cli) distinguish local bundles from live deployment.

## Boundaries and receipt

Checks use synthetic data and memory persistence. No live YouCam calls, face images, Supabase writes, migrations or Cloudflare uploads. The hackathon project remains parked; this follow-up restores reproducible continuation rather than starting new features.

The missing route and expired-date failure were reproduced before edits. Restoring the aggregate endpoint, anchoring the ignore rule and controlling the test clock made all 41 tests and types pass before dependency changes. The route includes a tested missing-campaign 404; existing campaign tests verify reward and real/synthetic evidence distinctions.

Patched Next/eslint-config-next to 16.5.3 and Vitest to 4.1.12, refreshed compatible ranges and applied only the OpenNext minifier child's Terser 5.51.4 patch. Full audit now has zero findings, from 32 initially (6 critical, 10 high, 16 moderate). Frozen install, lint, types, all 41 tests, synthetic seed, production build, five local pages with memory persistence, and OpenNext/Worker dry bundle pass on Node 24.24.0. Generated CSS was unchanged across the first documentation comparison. Hosted CI and current-revision review remain merge gates.

Local browser execution is unavailable in this workspace: the Playwright browser download resets, branded Chrome is absent, and the installed Chromium launcher points to a missing executable. No failed browser assertions were bypassed; the tests could not launch. The hosted workflow installs the matching Chromium binary and must pass all nine browser scenarios before merge. A supported executable override is available for environments that already contain a complete browser installation.

Portability adjustment: the tsx CLI attempted a Unix IPC listener denied by this workspace. The synthetic seed now uses the documented [Node preload integration](https://github.com/privatenumber/tsx/blob/master/docs/dev-api/node-cli.md), `node --import tsx scripts/seed.ts`, preserving its deterministic behavior without the CLI control socket. The seed script itself is unchanged.

## Hosted browser follow-up

The first hosted run passed eight of nine scenarios. The viewport audit found 17 pixels of horizontal scrolling at 768 pixels on the full campaign dashboard. Diagnostic bounds showed no overflowing element inside the main content. The shared header kept all navigation items on a single flex line; the app/demo shells hide that header and passed.

Plan before the layout edit: retain every navigation action and label, allow the header and action row to wrap when space is insufficient, keep the existing viewport assertion unchanged, and rerun all nine scenarios. [MDN flex-wrap](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/flex-wrap) describes line wrapping instead of clipping or dropping content. The installed Next CSS guide was read. Overflow diagnostics now cover the entire body, including navigation. No unconditional horizontal clipping is added. Hosted acceptance and review of the resulting revision remain required.
