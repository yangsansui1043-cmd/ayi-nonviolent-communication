$ErrorActionPreference = "Stop"

$PackageRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillName = "ayi-nonviolent-communication"
$Source = Join-Path $PackageRoot "skills\$SkillName"

if (-not (Test-Path -LiteralPath $Source)) {
    throw "Skill source not found: $Source"
}

if ($env:CODEX_HOME) {
    $CodexHome = $env:CODEX_HOME
} else {
    $CodexHome = Join-Path $HOME ".codex"
}

$SkillsDir = Join-Path $CodexHome "skills"
$Destination = Join-Path $SkillsDir $SkillName

New-Item -ItemType Directory -Path $SkillsDir -Force | Out-Null

if (Test-Path -LiteralPath $Destination) {
    Remove-Item -LiteralPath $Destination -Recurse -Force
}

Copy-Item -LiteralPath $Source -Destination $Destination -Recurse -Force

Write-Host "Installed $SkillName to $Destination"
Write-Host "Start a new Codex session, then use: 用非暴力沟通帮我..."
