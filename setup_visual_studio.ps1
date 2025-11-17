# Script pour guider l'installation de Visual Studio pour Flutter

Write-Host "`n=== INSTALLATION VISUAL STUDIO POUR FLUTTER ===" -ForegroundColor Cyan

Write-Host "`n📋 Options disponibles:" -ForegroundColor Yellow
Write-Host "`n1. Installer Visual Studio (pour Windows desktop)" -ForegroundColor Cyan
Write-Host "   - Nécessite ~30-60 minutes d'installation" -ForegroundColor Gray
Write-Host "   - Nécessite ~8-10 GB d'espace disque" -ForegroundColor Gray
Write-Host "   - Permet de développer pour Windows desktop" -ForegroundColor Gray

Write-Host "`n2. Utiliser Android (déjà configuré - RECOMMANDÉ)" -ForegroundColor Green
Write-Host "   - Déjà configuré sur votre système" -ForegroundColor Gray
Write-Host "   - Plus rapide pour commencer" -ForegroundColor Gray
Write-Host "   - Idéal pour le développement mobile" -ForegroundColor Gray

$choice = Read-Host "`nChoisissez une option (1 ou 2)"

if ($choice -eq "1") {
    Write-Host "`n🌐 Ouverture de la page de téléchargement Visual Studio..." -ForegroundColor Yellow
    Start-Process "https://visualstudio.microsoft.com/downloads/"
    
    Write-Host "`n📝 Instructions d'installation:" -ForegroundColor Cyan
    Write-Host "  1. Téléchargez 'Visual Studio Community' (gratuit)" -ForegroundColor White
    Write-Host "  2. Lors de l'installation, sélectionnez:" -ForegroundColor White
    Write-Host "     ✅ 'Desktop development with C++'" -ForegroundColor Green
    Write-Host "  3. Assurez-vous que tous les composants par défaut sont cochés" -ForegroundColor White
    Write-Host "  4. Cliquez sur 'Installer' et attendez (30-60 min)" -ForegroundColor White
    Write-Host "  5. Redémarrez votre terminal après l'installation" -ForegroundColor White
    Write-Host "  6. Vérifiez avec: flutter doctor" -ForegroundColor White
    Write-Host "  7. Relancez: flutter run -d windows" -ForegroundColor White
    
    Write-Host "`n📖 Guide détaillé: INSTALL_VISUAL_STUDIO.md" -ForegroundColor Yellow
} elseif ($choice -eq "2") {
    Write-Host "`n✅ Excellente choix ! Android est déjà configuré." -ForegroundColor Green
    
    Write-Host "`n📱 Pour lancer sur Android:" -ForegroundColor Cyan
    Write-Host "`nOption A: Émulateur Android" -ForegroundColor Yellow
    Write-Host "  1. Installez Android Studio (si pas déjà fait):" -ForegroundColor White
    Write-Host "     https://developer.android.com/studio" -ForegroundColor Gray
    Write-Host "  2. Ouvrez Android Studio > Tools > Device Manager" -ForegroundColor White
    Write-Host "  3. Créez/Démarrez un émulateur Android" -ForegroundColor White
    Write-Host "  4. Exécutez: flutter run -d android" -ForegroundColor White
    
    Write-Host "`nOption B: Device physique Android" -ForegroundColor Yellow
    Write-Host "  1. Activez 'Mode développeur' sur votre téléphone" -ForegroundColor White
    Write-Host "  2. Activez 'USB debugging' dans les options développeur" -ForegroundColor White
    Write-Host "  3. Connectez votre téléphone via USB" -ForegroundColor White
    Write-Host "  4. Exécutez: flutter run -d android" -ForegroundColor White
    
    Write-Host "`n🚀 Vérifier les devices Android disponibles:" -ForegroundColor Cyan
    flutter devices
    
    Write-Host "`n💡 Si un émulateur ou device est connecté, vous pouvez lancer:" -ForegroundColor Yellow
    Write-Host "   flutter run -d android" -ForegroundColor White
} else {
    Write-Host "`n❌ Choix invalide. Veuillez choisir 1 ou 2." -ForegroundColor Red
}

Write-Host "`n"



