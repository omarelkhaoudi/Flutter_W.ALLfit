# 🔐 Configuration Google OAuth pour Flutter

## ✅ Ce qui a été fait

1. ✅ Deep link configuré dans `AndroidManifest.xml`
2. ✅ Deep link configuré dans `Info.plist` (iOS)
3. ✅ Service d'authentification mis à jour
4. ✅ Design moderne de l'écran d'authentification
5. ✅ Configuration Supabase avec PKCE

## 📋 Étapes pour activer Google OAuth

### 1. Configurer dans Supabase Dashboard

1. Allez sur [Supabase Dashboard](https://app.supabase.com/)
2. Sélectionnez votre projet
3. Allez dans **Authentication** > **Providers**
4. Activez **Google** provider
5. Ajoutez vos **Client ID** et **Client Secret** de Google Cloud Console
6. Dans **Redirect URLs**, ajoutez :
   ```
   com.wallfit.mobile://login-callback
   ```

### 2. Configurer dans Google Cloud Console

1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Sélectionnez votre projet
3. Allez dans **APIs & Services** > **Credentials**
4. Créez ou modifiez votre **OAuth 2.0 Client ID**
5. Pour **Android**, ajoutez :
   - **Package name** : `com.wallfit.mobile`
   - **SHA-1 fingerprint** : (obtenez-le avec `./gradlew signingReport` dans le dossier `android`)
6. Pour **iOS**, ajoutez :
   - **Bundle ID** : (votre bundle ID iOS)
7. Dans **Authorized redirect URIs**, ajoutez :
   ```
   com.wallfit.mobile://login-callback
   ```

### 3. Obtenir le SHA-1 Fingerprint (Android)

```bash
cd flutter/android
./gradlew signingReport
```

Cherchez la ligne qui contient `SHA1:` dans la sortie et copiez-la dans Google Cloud Console.

### 4. Tester

1. Lancez l'application : `flutter run`
2. Cliquez sur "Continuer avec Google"
3. Sélectionnez votre compte Google
4. Vous devriez être redirigé vers l'application après authentification

## 🎨 Améliorations du Design

### Écran d'Authentification
- ✅ Design moderne avec gradients
- ✅ Animations et ombres
- ✅ Support du mode sombre
- ✅ Bouton Google avec style moderne
- ✅ Formulaire email/password amélioré

### Dashboard
- ✅ Cards avec gradients colorés
- ✅ Graphiques modernes
- ✅ Navigation améliorée
- ✅ Statistiques visuelles
- ✅ Support du mode sombre

## 🔧 Dépannage

### Le bouton Google ne fonctionne pas
1. Vérifiez que Google OAuth est activé dans Supabase
2. Vérifiez que le redirect URL est bien configuré dans Supabase
3. Vérifiez que le SHA-1 est bien ajouté dans Google Cloud Console
4. Vérifiez que le deep link est bien configuré dans AndroidManifest.xml

### Erreur "redirect_uri_mismatch"
- Vérifiez que `com.wallfit.mobile://login-callback` est bien dans :
  - Supabase Dashboard > Authentication > URL Configuration
  - Google Cloud Console > OAuth 2.0 Client > Authorized redirect URIs

### L'application ne se rouvre pas après Google OAuth
- Vérifiez que le deep link est bien configuré dans AndroidManifest.xml
- Vérifiez que `android:launchMode="singleTop"` est présent dans l'activity

## 📱 Test sur différents appareils

### Android
- Le deep link fonctionne automatiquement avec la configuration actuelle
- Testez sur un appareil physique ou un émulateur

### iOS
- Assurez-vous que le bundle ID correspond dans Info.plist
- Testez sur un appareil physique ou un simulateur

