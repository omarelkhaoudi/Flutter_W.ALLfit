# Script pour lancer l'application Flutter W.ALLfit
# Ce script s'assure de lancer depuis le bon dossier

Write-Host "`n=== W.ALLfit Flutter - Lancement ===" -ForegroundColor Cyan

# Vérifier que nous sommes dans le bon dossier
if (-not (Test-Path "pubspec.yaml")) {
    Write-Host "❌ Erreur: pubspec.yaml non trouvé" -ForegroundColor Red
    Write-Host "Assurez-vous d'être dans le dossier flutter/" -ForegroundColor Yellow
    exit 1
}

# Vérifier que Flutter est installé
$flutterCmd = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutterCmd) {
    Write-Host "❌ Flutter n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    Write-Host "Installez Flutter depuis: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor Yellow
    exit 1
}

Write-Host "`n📦 Installation des dépendances..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erreur lors de l'installation des dépendances" -ForegroundColor Red
    exit 1
}

Write-Host "`n📱 Vérification des devices disponibles..." -ForegroundColor Yellow
flutter devices

Write-Host "`n🚀 Lancement de l'application..." -ForegroundColor Green
Write-Host "Note: Pour Windows, utilisez: flutter run -d windows" -ForegroundColor Cyan
Write-Host "Note: Pour Android, utilisez: flutter run -d android" -ForegroundColor Cyan
Write-Host "Note: Évitez Chrome (problèmes connus avec Flutter web)`n" -ForegroundColor Yellow

# Vérifier si Windows est disponible
$devices = flutter devices 2>&1 | Out-String
if ($devices -match "windows") {
    Write-Host "✅ Windows détecté - Lancement sur Windows..." -ForegroundColor Green
    flutter run -d windows
} else {
    Write-Host "⚠️  Windows non détecté - Lancement interactif..." -ForegroundColor Yellow
    flutter run
}

