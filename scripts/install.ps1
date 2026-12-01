# Installs the Claude Code subagents.
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1                          -> ~\.claude\agents
#   powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -RepoPath ..\web-e2e-tests -> <repo>\.claude\agents
param([string]$RepoPath)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $PSScriptRoot
$target = if ($RepoPath) { Join-Path $RepoPath '.claude\agents' } else { Join-Path $HOME '.claude\agents' }
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item (Join-Path $here 'agents\*.md') $target -Force
Write-Host "Installed agents to $target"
Get-ChildItem $target | ForEach-Object { Write-Host "  $($_.Name)" }
