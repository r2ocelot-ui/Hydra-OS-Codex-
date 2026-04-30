$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$required = @(
  "README.md",
  "docs/REALIDAD_TECNICA.md",
  "docs/ROADMAP_V1.md",
  "scripts/build-iso.sh",
  "scripts/build-iso-wsl.ps1",
  "scripts/install-build-deps.sh",
  "docs/CREAR_USB_RUFUS.md",
  "docs/BUILD_SIN_DEBIAN_LOCAL.md",
  ".github/workflows/build-iso.yml",
  "config/package-lists/hydra-core.list.chroot",
  "config/package-lists/hydra-desktop.list.chroot",
  "config/package-lists/hydra-productivity.list.chroot",
  "config/package-lists/hydra-gaming.list.chroot",
  "config/hooks/live/020-hydra-calamares-branding.hook.chroot",
  "config/includes.chroot/etc/hydra-os-release",
  "config/includes.chroot/usr/share/applications/hydra-install.desktop"
)

$missing = @()
foreach ($item in $required) {
  $path = Join-Path $root $item
  if (-not (Test-Path $path)) {
    $missing += $item
  }
}

if ($missing.Count -gt 0) {
  Write-Error ("Missing required files:`n" + ($missing -join "`n"))
}

$packageLists = Get-ChildItem (Join-Path $root "config/package-lists") -Filter "*.list.chroot"
foreach ($list in $packageLists) {
  $content = Get-Content $list.FullName | Where-Object {
    $line = $_.Trim()
    $line.Length -gt 0 -and -not $line.StartsWith("#")
  }
  if ($content.Count -eq 0) {
    Write-Error "Package list is empty: $($list.FullName)"
  }
}

Write-Host "Hydra OS tree validation passed."
