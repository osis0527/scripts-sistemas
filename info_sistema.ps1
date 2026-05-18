# SCRIPT 3 - INFORMACION DEL SISTEMA

Write-Host "`n===== INFORMACION DEL SISTEMA ====="

$so = Get-CimInstance Win32_OperatingSystem
Write-Host "`nSISTEMA OPERATIVO"
Write-Host "----------------------------"
Write-Host "Nombre:       $($so.Caption)"
Write-Host "Version:      $($so.Version)"
Write-Host "Arquitectura: $($so.OSArchitecture)"

$cpu = Get-CimInstance Win32_Processor
Write-Host "`nPROCESADOR"
Write-Host "----------------------------"
Write-Host "Nombre:  $($cpu.Name)"
Write-Host "Nucleos: $($cpu.NumberOfCores)"
Write-Host "Hilos:   $($cpu.NumberOfLogicalProcessors)"

$ram = Get-CimInstance Win32_OperatingSystem
$ramTotal = [math]::Round($ram.TotalVisibleMemorySize / 1MB, 2)
$ramLibre = [math]::Round($ram.FreePhysicalMemory / 1MB, 2)
Write-Host "`nMEMORIA RAM"
Write-Host "----------------------------"
Write-Host "Total: $ramTotal GB"
Write-Host "Libre: $ramLibre GB"
Write-Host "Usada: $([math]::Round($ramTotal - $ramLibre, 2)) GB"

$disco = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$tamano = [math]::Round($disco.Size / 1GB, 2)
$libre = [math]::Round($disco.FreeSpace / 1GB, 2)
Write-Host "`nDISCO DURO (C:)"
Write-Host "----------------------------"
Write-Host "Total: $tamano GB"
Write-Host "Libre: $libre GB"
Write-Host "Usado: $([math]::Round($tamano - $libre, 2)) GB"

$procesos = (Get-Process).Count
Write-Host "`nPROCESOS"
Write-Host "----------------------------"
Write-Host "Procesos activos: $procesos"
