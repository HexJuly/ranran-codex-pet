$ErrorActionPreference = 'Stop'

$source = Join-Path $PSScriptRoot '..\pet'
$source = (Resolve-Path -LiteralPath $source).Path
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$target = Join-Path $codexHome 'pets\ranran'

if (-not (Test-Path -LiteralPath (Join-Path $source 'pet.json'))) {
    throw 'Missing pet/pet.json.'
}
if (-not (Test-Path -LiteralPath (Join-Path $source 'spritesheet.png'))) {
    throw 'Missing pet/spritesheet.png.'
}

New-Item -ItemType Directory -Path $target -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $source 'pet.json') -Destination $target -Force
Copy-Item -LiteralPath (Join-Path $source 'spritesheet.png') -Destination $target -Force

Write-Host "Installed Ranran to $target"
Write-Host 'Open Codex Settings -> Personalization -> Pets, click Refresh, then select custom:ranran.'
