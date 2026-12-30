import { defineConfig, devices } from "@playwright/test";

const browser = process.env.BEAUTYPROOF_BROWSER ?? (process.platform === "win32" ? "msedge" : "chromium");
if (!["chromium", "chrome", "msedge"].includes(browser)) throw new Error("Unsupported BEAUTYPROOF_BROWSER");

export default defineConfig({
  testDir: "./tests/e2e",
  timeout: 120_000,
  workers: 1,
  expect: { timeout: 30_000 },
  retries: 0,
  use: {
    baseURL: process.env.BEAUTYPROOF_BASE_URL || "http://localhost:3026",
    trace: "retain-on-failure",
    screenshot: "only-on-failure",
    launchOptions: { executablePath: process.env.BEAUTYPROOF_BROWSER_EXECUTABLE },
  },
  projects: [
    { name: `desktop-${browser}`, use: { ...devices["Desktop Chrome"], channel: browser === "chromium" ? undefined : browser } },
  ],
});
