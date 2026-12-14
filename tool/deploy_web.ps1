# Builds the Flutter web app and publishes it to the gh-pages branch
# (GitHub Pages). Run from anywhere; requires git credentials for the repo.
param(
    [string]$RepoUrl = 'https://github.com/talhaj-26/notice-board.git',
    [string]$BaseHref = '/notice-board/'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$deploy = Join-Path $env:TEMP 'notice_board_pages'

# Native tools write progress/warnings to stderr; PowerShell would treat that
# as a terminating error, so run them with 'Continue' and check the exit code.
function Invoke-Native([string]$label, [scriptblock]$action) {
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        & $action
        $code = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
    if ($code -ne 0) { throw "$label failed (exit code $code)" }
}

Push-Location $root
try {
    Invoke-Native 'flutter build' { flutter build web --release --base-href $BaseHref }
    New-Item -ItemType File 'build/web/.nojekyll' -Force | Out-Null

    if (Test-Path $deploy) { Remove-Item $deploy -Recurse -Force }
    New-Item -ItemType Directory $deploy | Out-Null
    Copy-Item 'build/web/*' $deploy -Recurse
    Copy-Item 'build/web/.nojekyll' $deploy

    Push-Location $deploy
    try {
        Invoke-Native 'git init' { git init -b gh-pages | Out-Null }
        Invoke-Native 'git add' { git add -A }
        Invoke-Native 'git commit' {
            git -c user.name='deploy' -c user.email='deploy@local' commit -m 'deploy: Flutter web build' | Out-Null
        }
        Invoke-Native 'git remote' { git remote add origin $RepoUrl }
        Invoke-Native 'git push' { git push --force origin gh-pages }
    } finally {
        Pop-Location
    }
} finally {
    Pop-Location
}
