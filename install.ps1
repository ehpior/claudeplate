$ErrorActionPreference = "Stop"

$repo = "https://github.com/ehpior/claudeplate"
$dest = "$env:USERPROFILE\.claude\commands"

Write-Host "Installing claudeplate..."

New-Item -ItemType Directory -Force -Path $dest | Out-Null
$temp = Join-Path $env:TEMP "claudeplate-$(Get-Random)"
git clone --depth 1 -q $repo $temp
Copy-Item -Recurse -Force "$temp\commands\*" $dest
Remove-Item -Recurse -Force $temp

Write-Host "Done! Commands installed to $dest"
