$npx = (Get-Command npx.cmd -ErrorAction Stop).Source
$cliArgs = @('--yes', '--package', '@playwright/cli', 'playwright-cli')
if ($env:PLAYWRIGHT_CLI_SESSION -and -not ($args -match '^--session(?:=|$)')) {
    $cliArgs += @('--session', $env:PLAYWRIGHT_CLI_SESSION)
}
& $npx @cliArgs @args
exit $LASTEXITCODE
