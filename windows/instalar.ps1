# Cabina Muse + Instinct + Tab en Windows: Kanvas + mesa local. Ejecutar en PowerShell.
$ErrorActionPreference = "Stop"
Write-Host "1) Python (mesa MCP, solo stdlib)"
winget install --id Python.Python.3.12 -e --accept-source-agreements --accept-package-agreements
Write-Host "2) Clon del repo unico (Kanvas + cabina)"
if (-not (Test-Path "$HOME\Kanvas-muse-instinct")) { git clone https://github.com/nicogarrr/Kanvas-muse-instinct "$HOME\Kanvas-muse-instinct" }
Set-Location "$HOME\Kanvas-muse-instinct"
py -3 tests\test_cabina.py
Write-Host "3) Tokens de agente (una vez; guardalos en tu gestor, no en chat)"
py -3 -m cabina init
Write-Host "Listo. Arranca la mesa con windows\arrancar-mesa.ps1"
