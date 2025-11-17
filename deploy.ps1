# Script de déploiement rapide pour W.ALLfit

Write-Host "🚀 Déploiement de W.ALLfit" -ForegroundColor Cyan
Write-Host ""

# Vérifier que Flutter est installé
Write-Host "📦 Vérification de Flutter..." -ForegroundColor Yellow
flutter --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Flutter n'est pas installé ou pas dans le PATH" -ForegroundColor Red
    exit 1
}

# Nettoyer le build précédent
Write-Host ""
Write-Host "🧹 Nettoyage des builds précédents..." -ForegroundColor Yellow
flutter clean

# Récupérer les dépendances
Write-Host ""
Write-Host "📥 Récupération des dépendances..." -ForegroundColor Yellow
flutter pub get

# Build pour le web
Write-Host ""
Write-Host "🔨 Build de l'application web..." -ForegroundColor Yellow
flutter build web --release

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erreur lors du build" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "✅ Build terminé avec succès !" -ForegroundColor Green
Write-Host ""
Write-Host "📁 Les fichiers sont dans : build/web" -ForegroundColor Cyan
Write-Host ""
Write-Host "🌐 Options de déploiement :" -ForegroundColor Cyan
Write-Host "   1. Vercel (Recommandé) : https://vercel.com" -ForegroundColor White
Write-Host "      → Drag & drop le dossier build/web" -ForegroundColor Gray
Write-Host ""
Write-Host "   2. Netlify : https://netlify.com" -ForegroundColor White
Write-Host "      → Drag & drop le dossier build/web" -ForegroundColor Gray
Write-Host ""
Write-Host "   3. Firebase : firebase deploy --only hosting" -ForegroundColor White
Write-Host ""
Write-Host "📖 Voir DEPLOIEMENT_RAPIDE.md pour les instructions détaillées" -ForegroundColor Yellow
Write-Host ""

