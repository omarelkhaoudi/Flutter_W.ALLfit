# Script pour pousser le projet Flutter sur GitHub

Write-Host "🚀 Push du projet W.ALLfit sur GitHub" -ForegroundColor Cyan
Write-Host ""

# Vérifier que Git est installé
Write-Host "📦 Vérification de Git..." -ForegroundColor Yellow
git --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Git n'est pas installé. Installez Git depuis https://git-scm.com" -ForegroundColor Red
    exit 1
}

# Vérifier si on est dans le bon dossier
if (-not (Test-Path "pubspec.yaml")) {
    Write-Host "❌ Vous devez être dans le dossier flutter" -ForegroundColor Red
    Write-Host "   Exécutez: cd flutter" -ForegroundColor Yellow
    exit 1
}

# Initialiser Git si pas déjà fait
if (-not (Test-Path ".git")) {
    Write-Host "📁 Initialisation de Git..." -ForegroundColor Yellow
    git init
}

# Vérifier le statut
Write-Host ""
Write-Host "📊 Statut du repository..." -ForegroundColor Yellow
git status

# Demander confirmation
Write-Host ""
$confirm = Read-Host "Voulez-vous continuer et pousser sur GitHub? (O/N)"
if ($confirm -ne "O" -and $confirm -ne "o" -and $confirm -ne "Y" -and $confirm -ne "y") {
    Write-Host "❌ Opération annulée" -ForegroundColor Red
    exit 0
}

# Ajouter tous les fichiers
Write-Host ""
Write-Host "➕ Ajout des fichiers..." -ForegroundColor Yellow
git add .

# Faire le commit
Write-Host ""
Write-Host "💾 Création du commit..." -ForegroundColor Yellow
$commitMessage = "Initial commit: W.ALLfit Flutter app"
git commit -m $commitMessage

if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Aucun changement à commiter ou erreur lors du commit" -ForegroundColor Yellow
}

# Renommer la branche en main
Write-Host ""
Write-Host "🌿 Configuration de la branche main..." -ForegroundColor Yellow
git branch -M main

# Vérifier si le remote existe déjà
$remoteExists = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "⚠️  Le remote 'origin' existe déjà" -ForegroundColor Yellow
    $updateRemote = Read-Host "Voulez-vous le mettre à jour? (O/N)"
    if ($updateRemote -eq "O" -or $updateRemote -eq "o" -or $updateRemote -eq "Y" -or $updateRemote -eq "y") {
        git remote set-url origin https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
        Write-Host "✅ Remote mis à jour" -ForegroundColor Green
    }
} else {
    Write-Host ""
    Write-Host "🔗 Ajout du remote GitHub..." -ForegroundColor Yellow
    git remote add origin https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
}

# Pousser sur GitHub
Write-Host ""
Write-Host "📤 Push sur GitHub..." -ForegroundColor Yellow
Write-Host "   (Vous devrez peut-être entrer vos identifiants GitHub)" -ForegroundColor Gray
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Projet poussé avec succès sur GitHub !" -ForegroundColor Green
    Write-Host ""
    Write-Host "🔗 Votre repository : https://github.com/omarelkhaoudi/Flutter_W.ALLfit" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "❌ Erreur lors du push" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 Solutions possibles :" -ForegroundColor Yellow
    Write-Host "   1. Vérifiez vos identifiants GitHub" -ForegroundColor White
    Write-Host "   2. Utilisez un Personal Access Token comme mot de passe" -ForegroundColor White
    Write-Host "   3. Vérifiez que le repository existe sur GitHub" -ForegroundColor White
    Write-Host ""
    Write-Host "📖 Voir PUSH_GITHUB.md pour plus d'aide" -ForegroundColor Yellow
}

