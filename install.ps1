# Safe dotfiles installer for Windows.
# Dry-run by default. Pass -Apply to actually copy files.
# Existing files are backed up with a timestamp before overwriting.
param([switch]$Apply)

$ErrorActionPreference = "Stop"
$SrcDir = $PSScriptRoot
$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"

$Files = @(
    @{ Source = "git/.gitconfig.example"; Dest = "$HOME/.gitconfig" },
    @{ Source = "powershell/Microsoft.PowerShell_profile.ps1.example"; Dest = $PROFILE },
    @{ Source = "vscode/settings.json"; Dest = "$env:APPDATA/Code/User/settings.json" }
)

foreach ($file in $Files) {
    $src = Join-Path $SrcDir $file.Source
    $dest = $file.Dest
    if (-not $Apply) {
        Write-Host "[dry-run] would copy $src -> $dest"
        continue
    }
    $destDir = Split-Path $dest -Parent
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }
    if (Test-Path $dest) {
        Copy-Item $dest "$dest.bak-$Stamp"
        Write-Host "backed up $dest -> $dest.bak-$Stamp"
    }
    Copy-Item $src $dest -Force
    Write-Host "copied $src -> $dest"
}

if (-not $Apply) {
    Write-Host "Dry-run only. Re-run with -Apply to install."
} else {
    Write-Host "Done. Remember to replace the placeholders in ~/.gitconfig."
}
