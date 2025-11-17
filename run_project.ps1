# Script pour lancer le projet Flutter W.ALLfit
# Exécutez ce script depuis le dossier mobile

Write-Host "`n=== LANCEMENT DU PROJET W.ALLFIT ===" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Flutter est installé
$flutterCheck = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $flutterCheck) {
    Write-Host "✗ Flutter n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Options :" -ForegroundColor Yellow
    Write-Host "1. Exécutez d'abord : .\setup_flutter.ps1" -ForegroundColor Cyan
    Write-Host "2. Ou installez Flutter manuellement (voir GUIDE_INSTALLATION_COMPLET.md)" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Appuyez sur Entrée pour quitter..."
    Read-Host
    exit 1
}

Write-Host "✓ Flutter est installé" -ForegroundColor Green
Write-Host ""

# Vérifier la version Flutter
Write-Host "Vérification de la version Flutter..." -ForegroundColor Yellow
flutter --version
Write-Host ""

# Vérifier la configuration
Write-Host "Vérification de la configuration (flutter doctor)..." -ForegroundColor Yellow
flutter doctor
Write-Host ""

# Installer les dépendances
Write-Host "Installation des dépendances (flutter pub get)..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Erreur lors de l'installation des dépendances" -ForegroundColor Red
    Write-Host "Appuyez sur Entrée pour quitter..."
    Read-Host
    exit 1
}
Write-Host "✓ Dépendances installées" -ForegroundColor Green
Write-Host ""

# Vérifier les appareils disponibles
Write-Host "Vérification des appareils disponibles..." -ForegroundColor Yellow
flutter devices
Write-Host ""

# Demander confirmation avant de lancer
Write-Host "Prêt à lancer l'application !" -ForegroundColor Green
Write-Host ""
$confirm = Read-Host "Voulez-vous lancer l'application maintenant ? (O/N)"
if ($confirm -ne "O" -and $confirm -ne "o" -and $confirm -ne "Y" -and $confirm -ne "y") {
    Write-Host "Annulé." -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "=== LANCEMENT DE L'APPLICATION ===" -ForegroundColor Green
Write-Host "Appuyez sur 'q' dans le terminal pour quitter l'application" -ForegroundColor Cyan
Write-Host "Appuyez sur 'r' pour hot reload" -ForegroundColor Cyan
Write-Host "Appuyez sur 'R' pour hot restart" -ForegroundColor Cyan
Write-Host ""

# Lancer l'application
flutter run

