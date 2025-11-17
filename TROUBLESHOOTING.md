# 🔧 Guide de Dépannage Flutter

## ❌ Erreur: "Unable to find suitable Visual Studio toolchain"

### Problème
Flutter a besoin de Visual Studio avec les outils C++ pour compiler les applications Windows.

### ✅ Solution
Installez Visual Studio Community avec la charge de travail "Desktop development with C++" :

1. Téléchargez depuis : https://visualstudio.microsoft.com/downloads/
2. Installez "Desktop development with C++"
3. Redémarrez votre terminal
4. Vérifiez : `flutter doctor`
5. Relancez : `flutter run -d windows`

📖 **Guide détaillé :** `INSTALL_VISUAL_STUDIO.md`

### 🚀 Alternative : Utiliser Android
Si Android est déjà configuré, vous pouvez utiliser Android au lieu de Windows :
```powershell
flutter run -d android
```

## ❌ Erreur: "Building with plugins requires symlink support"

### Problème
Flutter a besoin de créer des symlinks pour les plugins, ce qui nécessite le Mode Développeur sur Windows.

### ✅ Solution
Activez le Mode Développeur dans Windows :

1. Ouvrez les paramètres :
   ```powershell
   start ms-settings:developers
   ```

2. Activez "Mode développeur" (Developer Mode)

3. Relancez Flutter :
   ```powershell
   flutter run -d windows
   ```

📖 **Voir le guide détaillé :** `FIX_DEVELOPER_MODE.md`

## ❌ Erreur: "No supported devices connected"

### Problème
Cette erreur se produit quand le projet Flutter n'a pas les fichiers de configuration pour les plateformes disponibles (Windows, Web, etc.).

### ✅ Solution
Générer les fichiers de plateforme :
```powershell
flutter create . --platforms=windows,web
```

## ❌ Erreur: "DartDevelopmentServiceException: Failed to start Dart Development Service"

### Problème
Cette erreur se produit généralement quand :
1. Vous lancez depuis le mauvais dossier (`flutter/wallfit` au lieu de `flutter`)
2. Vous essayez de lancer sur Chrome (problèmes connus avec Flutter web)

### ✅ Solution

#### 1. Vérifier le bon dossier
Assurez-vous d'être dans le dossier `flutter/` (pas `flutter/wallfit/`):

```powershell
cd C:\Users\omar\Desktop\W.ALLfit\flutter
```

Vérifiez que `pubspec.yaml` existe :
```powershell
Test-Path pubspec.yaml
# Doit retourner: True
```

#### 2. Installer les dépendances
```powershell
flutter pub get
```

#### 3. Choisir le bon device

**❌ Évitez Chrome** (problèmes connus)

**✅ Utilisez Android ou Windows :**

```powershell
# Pour Android (recommandé)
flutter run -d android

# Pour Windows desktop
flutter run -d windows

# Pour voir tous les devices disponibles
flutter devices
```

#### 4. Utiliser le script automatique
```powershell
.\run_flutter.ps1
```

## 📱 Lancer sur Android

### Prérequis
- Android SDK installé
- Un émulateur Android lancé OU un device physique connecté

### Commandes
```powershell
# Vérifier les devices Android
flutter devices

# Lancer sur Android
flutter run -d android

# Si plusieurs devices, spécifiez l'ID
flutter run -d <device-id>
```

## 🖥️ Lancer sur Windows Desktop

### Prérequis
- Visual Studio avec "Desktop development with C++" workload

### Commandes
```powershell
flutter run -d windows
```

## 🌐 Problèmes avec Chrome/Web

Flutter web a des problèmes connus avec Chrome, notamment :
- Timeout lors du démarrage du Dart Development Service
- Erreurs de connexion au debugger

**Recommandation :** Utilisez Android ou Windows desktop pour le développement.

## 🔍 Autres problèmes courants

### "No devices found"
```powershell
# Vérifier les devices
flutter devices

# Pour Android, lancer un émulateur depuis Android Studio
# Ou connecter un device physique avec USB debugging activé
```

### "Flutter not found"
```powershell
# Vérifier que Flutter est dans le PATH
flutter doctor

# Si pas installé, voir QUICK_START.md
```

### Erreurs de dépendances
```powershell
# Nettoyer et réinstaller
flutter clean
flutter pub get
```

## 📚 Ressources

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Troubleshooting](https://flutter.dev/docs/get-started/install/windows#troubleshooting)
- [Supabase Flutter](https://supabase.com/docs/reference/dart/introduction)

