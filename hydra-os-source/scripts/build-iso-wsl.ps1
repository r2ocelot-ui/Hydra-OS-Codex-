$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$wsl = Get-Command wsl -ErrorAction SilentlyContinue

if (-not $wsl) {
  throw "WSL no esta instalado. Instala Debian WSL o construye la ISO desde una maquina Debian/Ubuntu."
}

function Invoke-Wsl {
  param(
    [Parameter(Mandatory = $true)]
    [string[]]$Arguments
  )

  & wsl @Arguments
  if ($LASTEXITCODE -ne 0) {
    throw "WSL fallo con codigo $LASTEXITCODE"
  }
}

$drive = $root.Path.Substring(0, 1).ToLowerInvariant()
$rest = $root.Path.Substring(2).Replace("\", "/")
$wslRoot = "/mnt/$drive$rest"

Write-Host "Hydra OS WSL build helper"
Write-Host "Workspace Windows: $($root.Path)"
Write-Host "Workspace WSL:     $wslRoot"

Write-Host "Comprobando WSL..."
& wsl sh -lc "uname -a >/dev/null && test -d '$wslRoot'"
if ($LASTEXITCODE -ne 0) {
  throw @"
No hay una distro WSL Linux funcionando o no puede acceder al workspace.

Instala Debian WSL con:
  wsl --install -d Debian

Despues reinicia esta orden:
  powershell -ExecutionPolicy Bypass -File scripts\build-iso-wsl.ps1
"@
}

Write-Host "Instalando dependencias de build dentro de WSL..."
Invoke-Wsl @("sh", "-lc", "cd '$wslRoot' && sudo scripts/install-build-deps.sh")

Write-Host "Construyendo ISO. Esto puede tardar bastante y descargar varios GB..."
Invoke-Wsl @("sh", "-lc", "cd '$wslRoot' && HYDRA_IMAGE_NAME=hydra-os-v1-rufus scripts/build-iso.sh")

$iso = Get-ChildItem $root -Filter "hydra-os-v1-rufus*.iso" | Sort-Object LastWriteTime -Descending | Select-Object -First 1

if (-not $iso) {
  throw "La build termino sin encontrar una ISO hydra-os-v1-rufus*.iso en $($root.Path)"
}

Write-Host ""
Write-Host "ISO lista para Rufus:"
Write-Host $iso.FullName

