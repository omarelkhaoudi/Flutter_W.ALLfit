# 🚀 Guide Complet : Installation Flutter et Lancement du Projet

## 📋 Table des matières
1. [Prérequis](#prérequis)
2. [Installation de Flutter](#installation-de-flutter)
3. [Configuration de l'environnement](#configuration-de-lenvironnement)
4. [Installation des dépendances du projet](#installation-des-dépendances-du-projet)
5. [Configuration Android](#configuration-android)
6. [Lancement de l'application](#lancement-de-lapplication)
7. [Dépannage](#dépannage)

---

## 📦 Prérequis

Avant de commencer, assurez-vous d'avoir :
- ✅ Windows 10/11
- ✅ Au moins 2 GB d'espace disque libre
- ✅ Connexion Internet stable
- ✅ PowerShell ou CMD

---

## 🔧 Étape 1 : Installation de Flutter

### Option A : Installation Automatique (Recommandé)

1. **Ouvrez PowerShell en tant qu'administrateur** :
   - Clic droit sur le menu Démarrer
   - Sélectionnez "Windows PowerShell (Admin)" ou "Terminal (Admin)"

2. **Naviguez vers le dossier mobile** :
   ```powershell
   cd C:\Users\omar\Desktop\W.ALLfit\mobile
   ```

3. **Exécutez le script d'installation** :
   ```powershell
   .\setup_flutter.ps1
   ```

4. **Suivez les instructions** :
   - Le script va vérifier si Git est installé
   - Si Git n'est pas installé, téléchargez-le depuis : https://git-scm.com/download/win
   - Le script installera Flutter automatiquement dans `C:\flutter`
   - Le script ajoutera Flutter au PATH

5. **Redémarrez PowerShell** après l'installation

### Option B : Installation Manuelle

1. **Téléchargez Flutter** :
   - Allez sur : https://docs.flutter.dev/get-started/install/windows
   - Cliquez sur "Download Flutter SDK"
   - Téléchargez le fichier ZIP (environ 1.5 GB)

2. **Extrayez Flutter** :
   - Créez un dossier `C:\flutter` (ou un autre emplacement de votre choix)
   - Extrayez le contenu du ZIP dans ce dossier
   - Vous devriez avoir : `C:\flutter\bin\flutter.bat`

3. **Ajoutez Flutter au PATH** :
   - Appuyez sur `Win + R`, tapez `sysdm.cpl`, puis Entrée
   - Cliquez sur l'onglet **"Avancé"**
   - Cliquez sur **"Variables d'environnement"**
   - Sous **"Variables utilisateur"**, sélectionnez **"Path"**
   - Cliquez sur **"Modifier"**
   - Cliquez sur **"Nouveau"**
   - Ajoutez : `C:\flutter\bin` (ou le chemin où vous avez extrait Flutter)
   - Cliquez sur **"OK"** partout

4. **Redémarrez PowerShell** pour que les changements prennent effet

---

## ✅ Étape 2 : Vérification de l'installation

1. **Ouvrez un nouveau PowerShell** (pas en administrateur cette fois)

2. **Vérifiez que Flutter est installé** :
   ```powershell
   flutter --version
   ```
   Vous devriez voir quelque chose comme :
   ```
   Flutter 3.x.x • channel stable • ...
   ```

3. **Exécutez flutter doctor** :
   ```powershell
   flutter doctor
   ```
   Cela va vérifier votre configuration et vous dire ce qui manque.

---

## 🛠️ Étape 3 : Installation d'Android Studio

Flutter nécessite Android Studio pour développer des applications Android.

### Installation d'Android Studio

1. **Téléchargez Android Studio** :
   - Allez sur : https://developer.android.com/studio
   - Cliquez sur "Download Android Studio"
   - Téléchargez le fichier d'installation (environ 1 GB)

2. **Installez Android Studio** :
   - Lancez le fichier d'installation
   - Suivez l'assistant d'installation
   - Cochez toutes les options par défaut
   - L'installation peut prendre 10-20 minutes

3. **Configurez Android Studio** :
   - Ouvrez Android Studio
   - Suivez l'assistant de configuration initial
   - Installez les composants recommandés :
     - ✅ Android SDK
     - ✅ Android SDK Platform
     - ✅ Android Virtual Device (AVD)

4. **Acceptez les licences Android** :
   ```powershell
   flutter doctor --android-licenses
   ```
   Tapez `y` pour accepter chaque licence.

---

## 📱 Étape 4 : Configuration d'un Émulateur Android (Optionnel mais Recommandé)

Si vous n'avez pas d'appareil Android physique, créez un émulateur :

1. **Ouvrez Android Studio**

2. **Créez un AVD (Android Virtual Device)** :
   - Cliquez sur "More Actions" > "Virtual Device Manager"
   - Cliquez sur "Create Device"
   - Choisissez un appareil (ex: Pixel 5)
   - Cliquez sur "Next"
   - Téléchargez une image système (ex: Android 13 - API 33)
   - Cliquez sur "Finish"

3. **Démarrez l'émulateur** :
   - Cliquez sur le bouton ▶️ à côté de votre AVD
   - Attendez que l'émulateur démarre (peut prendre 1-2 minutes)

---

## 📂 Étape 5 : Navigation vers le Projet

1. **Ouvrez PowerShell**

2. **Naviguez vers le dossier mobile** :
   ```powershell
   cd C:\Users\omar\Desktop\W.ALLfit\mobile
   ```

---

## 📦 Étape 6 : Installation des Dépendances

1. **Installez les packages Flutter** :
   ```powershell
   flutter pub get
   ```
   Cela va télécharger toutes les dépendances listées dans `pubspec.yaml`.

2. **Vérifiez que tout est prêt** :
   ```powershell
   flutter doctor
   ```
   Vous devriez voir des coches vertes (✓) pour :
   - Flutter
   - Android toolchain
   - Android Studio
   - VS Code (si installé)

---

## ⚙️ Étape 7 : Configuration de l'API Backend

1. **Vérifiez le fichier de configuration** :
   - Ouvrez `mobile/lib/config/supabase_config.dart`
   - Vérifiez que les URLs et clés Supabase sont correctes

2. **Vérifiez l'URL de l'API** :
   - Ouvrez `mobile/lib/services/api_service.dart`
   - Vérifiez que `baseUrl` pointe vers votre backend Express
   - Par défaut : `http://localhost:3000/api`
   - Pour un appareil physique : utilisez l'IP de votre machine (ex: `http://192.168.1.100:3000/api`)

---

## 🚀 Étape 8 : Lancement de l'Application

### Option A : Sur un Émulateur Android

1. **Démarrez l'émulateur** depuis Android Studio

2. **Vérifiez que l'émulateur est détecté** :
   ```powershell
   flutter devices
   ```
   Vous devriez voir votre émulateur listé.

3. **Lancez l'application** :
   ```powershell
   flutter run
   ```
   La première compilation peut prendre 2-5 minutes.

### Option B : Sur un Appareil Android Physique

1. **Activez le mode développeur** sur votre téléphone :
   - Allez dans **Paramètres** > **À propos du téléphone**
   - Appuyez 7 fois sur **"Numéro de build"**
   - Un message confirmera que vous êtes développeur

2. **Activez le débogage USB** :
   - Allez dans **Paramètres** > **Options pour les développeurs**
   - Activez **"Débogage USB"**

3. **Connectez votre téléphone** à l'ordinateur via USB

4. **Autorisez le débogage** :
   - Une popup apparaîtra sur votre téléphone
   - Cochez **"Toujours autoriser depuis cet ordinateur"**
   - Cliquez sur **"Autoriser"**

5. **Vérifiez que l'appareil est détecté** :
   ```powershell
   flutter devices
   ```

6. **Lancez l'application** :
   ```powershell
   flutter run
   ```

### Option C : Mode Debug avec Hot Reload

Une fois l'application lancée, vous pouvez :
- Appuyer sur `r` dans le terminal pour **hot reload** (recharger rapidement)
- Appuyer sur `R` pour **hot restart** (redémarrer l'app)
- Appuyer sur `q` pour **quitter**

---

## 🔍 Étape 9 : Vérification

Une fois l'application lancée, vous devriez voir :
- ✅ L'écran de démarrage (landing screen)
- ✅ La possibilité de vous connecter
- ✅ L'interface de l'application

---

## 🐛 Dépannage

### Problème : "flutter n'est pas reconnu"

**Solution** :
1. Vérifiez que Flutter est dans le PATH
2. Redémarrez PowerShell
3. Vérifiez le chemin : `C:\flutter\bin` doit être dans le PATH

### Problème : "No devices found"

**Solution** :
1. Vérifiez que l'émulateur est démarré OU que votre téléphone est connecté
2. Exécutez : `flutter devices`
3. Si rien n'apparaît, redémarrez l'émulateur ou reconnectez votre téléphone

### Problème : "Android licenses not accepted"

**Solution** :
```powershell
flutter doctor --android-licenses
```
Acceptez toutes les licences en tapant `y`.

### Problème : "Gradle build failed"

**Solution** :
1. Vérifiez votre connexion Internet
2. Vérifiez que Android Studio est installé
3. Essayez : `flutter clean` puis `flutter pub get`

### Problème : "Connection refused" (API)

**Solution** :
1. Vérifiez que votre backend Express est démarré
2. Si vous utilisez un appareil physique, utilisez l'IP de votre machine au lieu de `localhost`
3. Vérifiez le fichier `api_service.dart` pour l'URL correcte

### Problème : "SDK location not found"

**Solution** :
1. Ouvrez Android Studio
2. Allez dans **File** > **Settings** > **Appearance & Behavior** > **System Settings** > **Android SDK**
3. Notez le chemin du SDK (ex: `C:\Users\YourName\AppData\Local\Android\Sdk`)
4. Créez une variable d'environnement `ANDROID_HOME` avec ce chemin

---

## 📚 Commandes Utiles

```powershell
# Vérifier la version Flutter
flutter --version

# Vérifier la configuration
flutter doctor

# Voir les appareils disponibles
flutter devices

# Nettoyer le projet
flutter clean

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run

# Construire l'APK (pour distribution)
flutter build apk

# Construire l'APP Bundle (pour Google Play)
flutter build appbundle
```

---

## ✅ Checklist Finale

Avant de lancer l'application, vérifiez :

- [ ] Flutter est installé et dans le PATH
- [ ] `flutter doctor` montre des coches vertes
- [ ] Android Studio est installé
- [ ] Les licences Android sont acceptées
- [ ] Un émulateur est démarré OU un appareil est connecté
- [ ] Les dépendances sont installées (`flutter pub get`)
- [ ] Le backend Express est démarré (si nécessaire)
- [ ] L'URL de l'API est correcte dans `api_service.dart`

---

## 🎉 Félicitations !

Si tout fonctionne, vous devriez voir l'application W.ALLfit s'afficher sur votre écran !

Pour toute question ou problème, consultez :
- La documentation Flutter : https://docs.flutter.dev/
- Le fichier `README.md` du projet
- Le fichier `QUICK_START.md` pour un démarrage rapide

---

**Bon développement ! 🚀**

