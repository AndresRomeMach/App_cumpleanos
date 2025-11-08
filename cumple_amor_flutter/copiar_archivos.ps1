# Script para copiar archivos desde el proyecto Kivy al proyecto Flutter
# Ejecuta este script desde PowerShell

$origenKivy = "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor"
$destinoFlutter = "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"

Write-Host "🔄 Copiando archivos multimedia..." -ForegroundColor Cyan

# Crear carpetas si no existen
New-Item -ItemType Directory -Force -Path "$destinoFlutter\assets\images" | Out-Null
New-Item -ItemType Directory -Force -Path "$destinoFlutter\assets\audio" | Out-Null

# Lista de archivos a copiar
$imagenes = @(
    "fondo_cumple.jpg",
    "foto_de_dos.jpg",
    "corazon_brillante.png",
    "corazon_pequeno.png",
    "regalo.png"
)

$audios = @(
    "cumple_cancion.wav"
)

# Copiar imágenes
Write-Host "`n📷 Copiando imágenes..." -ForegroundColor Yellow
foreach ($img in $imagenes) {
    $origen = Join-Path $origenKivy $img
    $destino = Join-Path "$destinoFlutter\assets\images" $img
    
    if (Test-Path $origen) {
        Copy-Item $origen $destino -Force
        Write-Host "  ✓ $img copiado" -ForegroundColor Green
    } else {
        Write-Host "  ✗ $img no encontrado en origen" -ForegroundColor Red
    }
}

# Copiar audio
Write-Host "`n🎵 Copiando audio..." -ForegroundColor Yellow
foreach ($aud in $audios) {
    $origen = Join-Path $origenKivy $aud
    $destino = Join-Path "$destinoFlutter\assets\audio" $aud
    
    if (Test-Path $origen) {
        Copy-Item $origen $destino -Force
        Write-Host "  ✓ $aud copiado" -ForegroundColor Green
    } else {
        Write-Host "  ✗ $aud no encontrado en origen" -ForegroundColor Red
    }
}

Write-Host "`n✅ Proceso completado!" -ForegroundColor Green
Write-Host "`n📁 Archivos en assets/images:" -ForegroundColor Cyan
Get-ChildItem "$destinoFlutter\assets\images" | Format-Table Name, Length

Write-Host "📁 Archivos en assets/audio:" -ForegroundColor Cyan
Get-ChildItem "$destinoFlutter\assets\audio" | Format-Table Name, Length

Write-Host "`n🚀 Ahora puedes compilar tu APK ejecutando:" -ForegroundColor Yellow
Write-Host "   cd '$destinoFlutter'" -ForegroundColor White
Write-Host "   flutter pub get" -ForegroundColor White
Write-Host "   flutter build apk --release" -ForegroundColor White

Read-Host "`nPresiona Enter para salir"
