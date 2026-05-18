# SCRIPT 2 - LIMPIEZA DE ARCHIVOS TEMPORALES

$carpetasTemp = @(
    "$env:TEMP",
    "$env:USERPROFILE\AppData\Local\Temp"
)

$totalEliminados = 0

foreach ($carpeta in $carpetasTemp) {
    Write-Host "Limpiando: $carpeta"
    $archivos = Get-ChildItem $carpeta -Recurse -ErrorAction SilentlyContinue
    foreach ($archivo in $archivos) {
        try {
            Remove-Item $archivo.FullName -Force -Recurse -ErrorAction Stop
            $totalEliminados++
        } catch {
            Write-Host "No se pudo eliminar: $($archivo.Name)"
        }
    }
}

Write-Host "Limpieza completada."
Write-Host "Total eliminados: $totalEliminados"
