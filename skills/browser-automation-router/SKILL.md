---
name: browser-automation-router
description: Choose a browser surface when the right tool or login state is unclear. Route between the in-app Browser, signed-in Chrome, and supported fallbacks.
---

# Browser Automation Router

Choose the narrowest reliable browser surface before acting. If the task already specifies a supported surface and its account and capability boundaries are clear, use that surface's workflow directly.

## Route Order

1. Prefer a purpose-built connector, API, or CLI when it fully supports the requested read or write action.
2. Use Codex's in-app Browser for public pages, localhost, visual review, annotations, downloads, and isolated sign-in state.
3. Use the current host's approved Chrome surface when the task requires the user's existing Chrome profile, signed-in session, open tabs, or extensions.
4. Use `$playwright` for deterministic terminal/CI runs, repeatable regression suites, tracing, or unattended batch execution.
5. Use a platform-specific automation script only when it exposes a tested batch/export contract that the native browser surface does not replace.
6. A unified Computer Use tool can expose both browsers and native apps. Select its browser surface for browser work.

## Native Browser Rule

- Do not maintain custom JavaScript snippets, selectors, browser launchers, cookie importers, or profile-path logic for ordinary interactive browser work.
- Follow the current browser tool’s live documentation. Do not copy its internal bootstrap code into this repository.
- Prefer visible page state, snapshots, semantic locators, normal clicks/fills, and screenshots.
- Use page evaluation only when a high-level read-only operation cannot obtain the evidence. Never use it to inspect cookies, local storage, passwords, tokens, or profile files.
- Reuse the current browser binding or claimed tab during the task; do not create duplicate sessions without a reason.

## Fail-Closed Capability Gate

Inspect the tools exposed in this session. A unified browser tool such as `cua_repl` can expose the in-app Browser and an authorized existing Chrome profile. Check that the requested surface, tab and operation are available. The in-app Browser has separate sign-in state. If the required surface is unavailable, use a supported fallback only when it meets the same account and evidence requirements.

## Write Gates

- Keep navigation and read-only extraction separate from publish, comment, follow, like, bookmark, delete, account-switch, or settings changes.
- Confirm the active account and exact write action immediately before execution.
- Stop on captcha, unexpected login, wrong account, permission prompts, ambiguous targets, or changed page state.
- Never commit credentials, cookies, login state, QR payloads, or local Chrome profile paths.

## Evidence

Return the selected surface, capability check, target account boundary, actions performed, screenshots or output artifacts, blocked steps, and fallback used. Do not claim success from planned actions alone.
