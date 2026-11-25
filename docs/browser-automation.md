# Browser Automation Routing

This repository treats browser automation as a routing problem rather than a reason to maintain page-specific JavaScript by default.

## Runtime capabilities

Use the surfaces exposed by the current tool (including `cua_repl`). Check the target browser, account and requested operation before choosing a fallback.

## Routing Matrix

| Need | Default surface | Why |
| --- | --- | --- |
| Public page, localhost, visual QA, annotations, downloads | Codex in-app Browser | Shared page view inside the desktop app; isolated browser state |
| Existing Chrome login, open tab, profile, or extension | Authorized Chrome surface | Reuses the user's approved Chrome session without copying profile paths or cookies |
| CI, repeatable regression, traces, unattended batch runs | `playwright` | Deterministic CLI/test execution and durable artifacts |
| Platform batch export or a tested command contract | Platform-specific script | Keeps stable bulk behavior that interactive browser actions do not replace |
| Browser-external desktop UI | Computer Use | Handles native GUI surfaces outside browser control |

Prefer a purpose-built connector, API, or CLI before any browser when it supports the complete requested action.

## What Changes

- Interactive browser work no longer starts by writing or loading repository-maintained JavaScript snippets.
- Logged-in tasks use the authorized Chrome surface instead of manually launching Chrome with a repository-owned profile path.
- The in-app Browser is preferred for local frontend review and public pages.
- Existing Playwright and platform scripts remain available for deterministic or batch work.
- Cookie import, local-storage inspection, profile copying, and hidden login-state extraction remain prohibited.

## What Does Not Change

- Browser tools still have an implementation layer; this policy removes custom browser glue from the skill repository, not JavaScript from the web platform.
- Product JavaScript, WebGL assets, HTML interaction code, Playwright test files, and rendering scripts remain valid when they are part of the deliverable or a reproducible test pipeline.
- Publishing and account mutations still require explicit authorization immediately before the action.

## Fail-Closed Checks

Before using the native route, confirm:

1. The requested browser surface is exposed by the current tool.
2. The intended surface matches the login-state requirement.
3. The active account and target page are correct.
4. The requested action is read-only or has fresh write authorization.
5. A named Playwright or platform-script fallback exists if the native surface is unavailable.

If any check fails, stop or use the declared fallback and report which capability was missing.
