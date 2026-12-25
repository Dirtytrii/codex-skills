---
name: "playwright"
description: Use for deterministic terminal or CI browser automation with playwright-cli, including repeatable regressions, traces, and unattended batches.
---


# Playwright CLI Skill

Drive a real browser from the terminal using `playwright-cli`. Prefer the bundled wrapper script so the CLI works even when it is not globally installed.
Treat this skill as the deterministic CLI/CI lane. For interactive browsing, localhost visual review, or a user's existing Chrome session, load `$browser-automation-router` and prefer the native Browser/Chrome surface when available. Do not pivot to `@playwright/test` unless the user explicitly asks for test files.

## Route Gate

Use this CLI lane when at least one is true:

- the workflow must run in CI or without a user-owned browser session;
- repeatability, traces, scripted assertions, or durable regression artifacts matter;
- the requested interactive surface is unavailable and the user accepts the fallback;
- the repository already owns Playwright tests that should be extended.

Do not use this lane merely to reuse an existing Chrome login. Do not import cookies, copy a Chrome profile, or replace a supported Browser/Chrome interaction with custom JavaScript.

## Run from the installed skill

Set the skill file variable to the absolute path of the SKILL.md you just loaded. Keep the working directory in the target project so screenshots and relative inputs resolve there.

PowerShell:

```powershell
Get-Command npx.cmd -ErrorAction Stop
$pwcli = Join-Path (Split-Path -LiteralPath $skillFile) 'scripts/playwright_cli.ps1'
& $pwcli --help
```

Bash:

```bash
command -v npx
PWCLI="$(dirname "$skill_file")/scripts/playwright_cli.sh"
bash "$PWCLI" --help
```

Use the matching wrapper for the examples below. For a PowerShell interaction use `& $pwcli snapshot`. Both honor `PLAYWRIGHT_CLI_SESSION` unless an explicit session is supplied.

## Quick start

Use the wrapper script:

```bash
bash "$PWCLI" open https://playwright.dev --headed
bash "$PWCLI" snapshot
bash "$PWCLI" click e15
bash "$PWCLI" type "Playwright"
bash "$PWCLI" press Enter
bash "$PWCLI" screenshot
```

If the user prefers a global install, this is also valid:

```bash
npm install -g @playwright/cli@latest
playwright-cli --help
```

## Core workflow

1. Open the page.
2. Snapshot to get stable element refs.
3. Interact using refs from the latest snapshot.
4. Re-snapshot after navigation or significant DOM changes.
5. Capture artifacts (screenshot, pdf, traces) when useful.

Minimal loop:

```bash
bash "$PWCLI" open https://example.com
bash "$PWCLI" snapshot
bash "$PWCLI" click e3
bash "$PWCLI" snapshot
```

## When to snapshot again

Snapshot again after:

- navigation
- clicking elements that change the UI substantially
- opening/closing modals or menus
- tab switches

Refs can go stale. When a command fails due to a missing ref, snapshot again.

## Recommended patterns

### Form fill and submit

```bash
bash "$PWCLI" open https://example.com/form
bash "$PWCLI" snapshot
bash "$PWCLI" fill e1 "user@example.com"
bash "$PWCLI" fill e2 "password123"
bash "$PWCLI" click e3
bash "$PWCLI" snapshot
```

### Debug a UI flow with traces

```bash
bash "$PWCLI" open https://example.com --headed
bash "$PWCLI" tracing-start
# ...interactions...
bash "$PWCLI" tracing-stop
```

### Multi-tab work

```bash
bash "$PWCLI" tab-new https://example.com
bash "$PWCLI" tab-list
bash "$PWCLI" tab-select 0
bash "$PWCLI" snapshot
```

## Wrapper script

The wrapper script uses `npx --package @playwright/cli playwright-cli` so the CLI can run without a global install:

```bash
bash "$PWCLI" --help
```

Prefer the wrapper unless the repository already standardizes on a global install.

## References

Open only what you need:

- CLI command reference: `references/cli.md`
- Practical workflows and troubleshooting: `references/workflows.md`

## Guardrails

- Always snapshot before referencing element ids like `e12`.
- Re-snapshot when refs seem stale.
- Prefer explicit commands over `eval` and `run-code` unless needed.
- When you do not have a fresh snapshot, use placeholder refs like `eX` and say why; do not bypass refs with `run-code`.
- Use `--headed` when a visual check will help.
- When capturing artifacts in this repo, use `output/playwright/` and avoid introducing new top-level artifact folders.
- Default to CLI commands and workflows, not Playwright test specs.
