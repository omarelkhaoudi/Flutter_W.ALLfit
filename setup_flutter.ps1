# Script d'installation et configuration Flutter pour Windows
# Exécutez ce script en tant qu'administrateur : Right-click > Run as Administrator

Write-Host "`n=== CONFIGURATION FLUTTER ===" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Flutter est déjà installé
$flutterPaths = @(
    "C:\flutter\bin\flutter.bat",
    "$env:USERPROFILE\flutter\bin\flutter.bat",
    "$env:LOCALAPPDATA\flutter\bin\flutter.bat"
)

$flutterFound = $false
$flutterPath = ""

foreach ($path in $flutterPaths) {
    if (Test-Path $path) {
        $flutterFound = $true
        $flutterPath = Split-Path (Split-Path $path -Parent) -Parent
        Write-Host "✓ Flutter trouvé à : $flutterPath" -ForegroundColor Green
        break
    }
}

if (-not $flutterFound) {
    Write-Host "✗ Flutter n'est pas installé." -ForegroundColor Red
    Write-Host ""
    Write-Host "Options d'installation :" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Installation automatique via Git (Recommandé)" -ForegroundColor Cyan
    Write-Host "   Cette option va cloner Flutter dans C:\flutter"
    Write-Host ""
    Write-Host "2. Installation manuelle" -ForegroundColor Cyan
    Write-Host "   - Téléchargez depuis : https://docs.flutter.dev/get-started/install/windows"
    Write-Host "   - Extrayez dans C:\flutter"
    Write-Host "   - Relancez ce script"
    Write-Host ""
    
    $choice = Read-Host "Voulez-vous installer Flutter automatiquement ? (O/N)"
    
    if ($choice -eq "O" -or $choice -eq "o" -or $choice -eq "Y" -or $choice -eq "y") {
        Write-Host ""
        Write-Host "Vérification de Git..." -ForegroundColor Yellow
        
        # Vérifier si Git est installé
        $gitCheck = Get-Command git -ErrorAction SilentlyContinue
        if ($gitCheck) {
            Write-Host "✓ Git est installé" -ForegroundColor Green
        } else {
            Write-Host "✗ Git n'est pas installé" -ForegroundColor Red
            Write-Host ""
            Write-Host "Options :" -ForegroundColor Yellow
            Write-Host "1. Installer Git (Recommandé) : https://git-scm.com/download/win" -ForegroundColor Cyan
            Write-Host "   Puis relancez ce script." -ForegroundColor Cyan
            Write-Host ""
            Write-Host "2. Installer Flutter manuellement (sans Git) :" -ForegroundColor Cyan
            Write-Host "   - Téléchargez depuis : https://docs.flutter.dev/get-started/install/windows" -ForegroundColor White
            Write-Host "   - Extrayez dans C:\flutter" -ForegroundColor White
            Write-Host "   - Ajoutez C:\flutter\bin au PATH" -ForegroundColor White
            Write-Host "   - Redémarrez PowerShell" -ForegroundColor White
            Write-Host ""
            Write-Host "Voir INSTALLER_GIT.md pour plus de détails." -ForegroundColor Yellow
            Write-Host ""
            exit 1
        }
        
        Write-Host ""
        Write-Host "Installation de Flutter dans C:\flutter..." -ForegroundColor Yellow
        Write-Host "Cela peut prendre quelques minutes..." -ForegroundColor Yellow
        
        if (Test-Path "C:\flutter") {
            Write-Host "Le dossier C:\flutter existe déjà." -ForegroundColor Yellow
            $overwrite = Read-Host "Voulez-vous le supprimer et réinstaller ? (O/N)"
            if ($overwrite -eq "O" -or $overwrite -eq "o") {
                Remove-Item -Path "C:\flutter" -Recurse -Force
            } else {
                Write-Host "Installation annulée." -ForegroundColor Yellow
                exit 0
            }
        }
        
        $cloneResult = git clone https://github.com/flutter/flutter.git -b stable C:\flutter 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Flutter installé avec succès !" -ForegroundColor Green
            $flutterPath = "C:\flutter"
            $flutterFound = $true
        } else {
            Write-Host "✗ Erreur lors de l'installation : $cloneResult" -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host "Installation annulée. Installez Flutter manuellement puis relancez ce script." -ForegroundColor Yellow
        exit 0
    }
}

if ($flutterFound) {
    Write-Host ""
    Write-Host "=== CONFIGURATION DU PATH ===" -ForegroundColor Cyan
    
    $flutterBinPath = Join-Path $flutterPath "bin"
    $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
    
    if ($currentPath -notlike "*$flutterBinPath*") {
        Write-Host "Ajout de Flutter au PATH utilisateur..." -ForegroundColor Yellow
        
        try {
            $newPath = $currentPath + ";$flutterBinPath"
            [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
            Write-Host "✓ Flutter ajouté au PATH" -ForegroundColor Green
            Write-Host ""
            Write-Host "⚠ IMPORTANT : Redémarrez PowerShell pour que les changements prennent effet !" -ForegroundColor Yellow
            Write-Host ""
        } catch {
            Write-Host "✗ Erreur lors de l'ajout au PATH : $_" -ForegroundColor Red
            Write-Host ""
            Write-Host "Ajoutez manuellement au PATH : $flutterBinPath" -ForegroundColor Yellow
        }
    } else {
        Write-Host "✓ Flutter est déjà dans le PATH" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "=== VÉRIFICATION ===" -ForegroundColor Cyan
    
    # Ajouter temporairement au PATH de cette session
    $env:Path = "$flutterBinPath;$env:Path"
    
    Write-Host "Vérification de la version Flutter..." -ForegroundColor Yellow
    if (Test-Path "$flutterBinPath\flutter.bat") {
        & "$flutterBinPath\flutter.bat" --version
        Write-Host ""
        Write-Host "Exécution de flutter doctor..." -ForegroundColor Yellow
        & "$flutterBinPath\flutter.bat" doctor
    } else {
        Write-Host "✗ Flutter.bat introuvable dans : $flutterBinPath" -ForegroundColor Red
        Write-Host ""
        Write-Host "Redémarrez PowerShell et essayez : flutter doctor" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "=== PROCHAINES ÉTAPES ===" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Redémarrez PowerShell (fermez et rouvrez)" -ForegroundColor Yellow
    Write-Host "2. Naviguez vers le dossier mobile : cd C:\Users\omar\Desktop\W.ALLfit\mobile" -ForegroundColor Yellow
    Write-Host "3. Installez les dépendances : flutter pub get" -ForegroundColor Yellow
    Write-Host "4. Vérifiez l'installation : flutter doctor" -ForegroundColor Yellow
    Write-Host "5. Lancez l'app : flutter run" -ForegroundColor Yellow
    Write-Host ""
}

