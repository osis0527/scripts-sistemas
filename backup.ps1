# SCRIPT 1 - BACKUP AUTOMATICO DE CARPETAS

$origen = "$env:USERPROFILE\Documents"
$destino = "$env:USERPROFILE\Desktop\Backup_$(Get-Date -Format 'yyyy-MM-dd')"

if (-not (Test-Path $destino)) {
    New-Item -ItemType Directory -Path $destino
    Write-Host "Carpeta de backup creada: $destino"
}

Copy-Item -Path "$origen\*" -Destination $destino -Recurse -Force
Write-Host "Backup completado correctamente."
Write-Host "Archivos copiados a: $destino"

$tamano = (Get-ChildItem $destino -Recurse | Measure-Object -Property Length -Sum).Sum / 1MB
Write-Host "Tamano del backup: $([math]::Round($tamano, 2)) MB"
