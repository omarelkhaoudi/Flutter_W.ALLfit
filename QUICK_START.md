# 🚀 Guide de Démarrage Rapide - Flutter

## Étape 1 : Installer Flutter

### Windows

1. **Télécharger Flutter**
   - Allez sur https://flutter.dev/docs/get-started/install/windows
   - Téléchargez le SDK Flutter
   - Extrayez-le dans un dossier (ex: `C:\src\flutter`)

2. **Ajouter Flutter au PATH**
   - Ouvrez les Variables d'environnement
   - Ajoutez `C:\src\flutter\bin` au PATH système

3. **Vérifier l'installation**
   ```powershell
   flutter doctor
   ```

### Alternative : Utiliser le script PowerShell

```powershell
.\setup_flutter.ps1
```

## Étape 2 : Installer les dépendances

```powershell
cd mobile
flutter pub get
```

## Étape 3 : Configurer l'environnement

Les credentials Supabase sont déjà configurés dans `lib/config/supabase_config.dart`.

Si vous devez les modifier, éditez ce fichier.

## Étape 4 : Lancer l'application

### Android

```powershell
flutter run
```

Ou spécifiquement pour Android :
```powershell
flutter run -d android
```

### iOS (macOS uniquement)

```powershell
flutter run -d ios
```

## 📱 Configuration OAuth Google

### Android

1. Dans [Google Cloud Console](https://console.cloud.google.com/), allez dans **APIs & Services > Credentials**
2. Sélectionnez votre OAuth 2.0 Client ID
3. Ajoutez l'URI de redirection autorisé :
   ```
   com.wallfit.mobile://login-callback
   ```

### iOS

1. Dans [Google Cloud Console](https://console.cloud.google.com/), allez dans **APIs & Services > Credentials**
2. Sélectionnez votre OAuth 2.0 Client ID
3. Ajoutez l'URI de redirection autorisé :
   ```
   com.wallfit.mobile://login-callback
   ```

## 🔧 Commandes Utiles

```powershell
# Vérifier l'installation Flutter
flutter doctor

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run

# Lancer sur un device spécifique
flutter devices                    # Lister les devices
flutter run -d <device-id>         # Lancer sur un device

# Nettoyer le projet
flutter clean

# Analyser le code
flutter analyze

# Formater le code
flutter format .
```

## ⚠️ Problèmes Courants

### Flutter non trouvé
- Vérifiez que Flutter est dans votre PATH
- Redémarrez votre terminal après l'ajout au PATH

### Erreur de build Android
- Vérifiez que Android Studio est installé
- Exécutez `flutter doctor` pour voir les problèmes

### Erreur de connexion API
- Vérifiez que le backend est lancé (port 5000)
- Pour Android emulator : `http://10.0.2.2:5000`
- Pour iOS simulator : `http://localhost:5000`

## 📚 Documentation

- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Flutter](https://supabase.com/docs/reference/dart/introduction)
- [GoRouter](https://pub.dev/packages/go_router)
