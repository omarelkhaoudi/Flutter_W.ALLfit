# ✅ Checklist : Ce qu'il faut pour lancer le projet mobile

## 📋 Prérequis

### ✅ Déjà installé
- [x] Git (version 2.50.1)

### ❌ À installer

#### 1. Flutter SDK
- [ ] Flutter installé
- [ ] Flutter dans le PATH
- [ ] `flutter --version` fonctionne
- [ ] `flutter doctor` montre des coches vertes

#### 2. Android Studio
- [ ] Android Studio installé
- [ ] Android SDK installé
- [ ] Licences Android acceptées (`flutter doctor --android-licenses`)

#### 3. Appareil de test
**Option A : Émulateur Android**
- [ ] Android Studio installé
- [ ] AVD (Android Virtual Device) créé
- [ ] Émulateur démarré

**Option B : Téléphone Android**
- [ ] Mode développeur activé
- [ ] Débogage USB activé
- [ ] Téléphone connecté via USB
- [ ] Autorisation de débogage acceptée

---

## 🚀 Étapes pour lancer

### Étape 1 : Installer Flutter

**Option A : Automatique (avec Git)**
```powershell
cd C:\Users\omar\Desktop\W.ALLfit\mobile
# Le script setup_flutter.ps1 devrait installer Flutter
# Si le script ne fonctionne pas, utilisez l'option B
```

**Option B : Manuel**
1. Téléchargez Flutter : https://docs.flutter.dev/get-started/install/windows
2. Extrayez dans `C:\flutter`
3. Ajoutez `C:\flutter\bin` au PATH système
4. Redémarrez PowerShell

**Vérification :**
```powershell
flutter --version
flutter doctor
```

---

### Étape 2 : Installer Android Studio

1. Téléchargez : https://developer.android.com/studio
2. Installez avec les composants par défaut
3. Ouvrez Android Studio et configurez l'SDK
4. Acceptez les licences :
   ```powershell
   flutter doctor --android-licenses
   ```

---

### Étape 3 : Préparer un appareil

**Option A : Créer un émulateur**
1. Ouvrez Android Studio
2. Tools → Device Manager
3. Create Device
4. Choisissez un appareil (ex: Pixel 5)
5. Téléchargez une image système (ex: Android 13)
6. Démarrez l'émulateur

**Option B : Connecter un téléphone**
1. Activez le mode développeur (Paramètres → À propos → Appuyez 7 fois sur "Numéro de build")
2. Activez le débogage USB (Paramètres → Options développeur)
3. Connectez le téléphone via USB
4. Acceptez l'autorisation de débogage

**Vérification :**
```powershell
flutter devices
```
Vous devriez voir votre appareil listé.

---

### Étape 4 : Installer les dépendances du projet

```powershell
cd C:\Users\omar\Desktop\W.ALLfit\mobile
flutter pub get
```

---

### Étape 5 : Lancer l'application

```powershell
flutter run
```

---

## 🎯 Résumé rapide

**Minimum requis pour lancer :**
1. ✅ Git (déjà installé)
2. ❌ Flutter SDK
3. ❌ Android Studio
4. ❌ Un appareil (émulateur ou téléphone)

**Commandes essentielles :**
```powershell
# Vérifier Flutter
flutter --version
flutter doctor

# Vérifier les appareils
flutter devices

# Installer les dépendances
flutter pub get

# Lancer l'app
flutter run
```

---

## ⚠️ Problèmes courants

**"flutter n'est pas reconnu"**
→ Flutter n'est pas dans le PATH → Ajoutez `C:\flutter\bin` au PATH

**"No devices found"**
→ Aucun appareil disponible → Démarrez un émulateur ou connectez un téléphone

**"Android licenses not accepted"**
→ Exécutez : `flutter doctor --android-licenses` et acceptez toutes les licences

---

**Une fois tout installé, vous pourrez lancer le projet avec `flutter run` ! 🚀**

