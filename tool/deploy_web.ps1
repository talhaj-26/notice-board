# Builds the Flutter web app and publishes it to the gh-pages branch
# (GitHub Pages). Run from anywhere; requires git credentials for the repo.
param(
    [string]$RepoUrl = 'https://github.com/talhaj-26/notice-board.git',
    [string]$BaseHref = '/notice-board/'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$deploy = Join-Path $env:TEMP 'notice_board_pages'

Push-Location $root
try {
    flutter build web --release --base-href $BaseHref
    New-Item -ItemType File 'build/web/.nojekyll' -Force | Out-Null

    if (Test-Path $deploy) { Remove-Item $deploy -Recurse -Force }
    New-Item -ItemType Directory $deploy | Out-Null
    Copy-Item 'build/web/*' $deploy -Recurse
    Copy-Item 'build/web/.nojekyll' $deploy

    Push-Location $deploy
    try {
        git init -b gh-pages | Out-Null
        git add -A
        git -c user.name='deploy' -c user.email='deploy@local' commit -m 'deploy: Flutter web build' | Out-Null
        git remote add origin $RepoUrl
        git push --force origin gh-pages
    } finally {
        Pop-Location
    }
} finally {
    Pop-Location
}
