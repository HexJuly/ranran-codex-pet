$ErrorActionPreference = 'Stop'

$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$petsRoot = Join-Path $codexHome 'pets'
$target = Join-Path $petsRoot 'ranran'

if (-not (Test-Path -LiteralPath $target -PathType Container)) {
    Write-Host "Ranran is not installed at $target"
    exit 0
}

$manifestPath = Join-Path $target 'pet.json'
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    throw "Refusing to remove a directory without pet.json: $target"
}

$manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
if ($manifest.id -ne 'ranran') {
    throw "Refusing to remove a pet whose id is not ranran: $target"
}

$resolvedPetsRoot = [System.IO.Path]::GetFullPath($petsRoot).TrimEnd('\', '/')
$resolvedTarget = [System.IO.Path]::GetFullPath($target).TrimEnd('\', '/')
$expectedTarget = Join-Path $resolvedPetsRoot 'ranran'
if ($resolvedTarget -ne $expectedTarget) {
    throw "Unexpected uninstall target: $resolvedTarget"
}

Remove-Item -LiteralPath $resolvedTarget -Recurse -Force
Write-Host "Uninstalled Ranran from $resolvedTarget"
Write-Host 'Open Codex Settings -> Personalization -> Pets and click Refresh.'
