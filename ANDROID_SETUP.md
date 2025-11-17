# 🤖 Configuration Android pour W.ALLfit

## 📋 Étapes de configuration

### 1. Obtenir le SHA-1 Fingerprint

Pour que Google OAuth fonctionne sur Android, vous devez ajouter votre SHA-1 fingerprint dans Google Cloud Console.

#### Méthode 1 : Via Gradle (Recommandé)

```bash
cd android
./gradlew signingReport
```

Cherchez la ligne qui contient `SHA1:` dans la sortie.

#### Méthode 2 : Via Keytool

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### 2. Ajouter le SHA-1 dans Google Cloud Console

1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Sélectionnez votre projet
3. Allez dans **APIs & Services** > **Credentials**
4. Cliquez sur votre OAuth 2.0 Client ID (Android)
5. Ajoutez le SHA-1 fingerprint dans la section **SHA-1 certificate fingerprints**

### 3. Configurer le Redirect URI dans Supabase

1. Allez sur votre [Supabase Dashboard](https://app.supabase.com/)
2. Allez dans **Authentication** > **URL Configuration**
3. Ajoutez dans **Redirect URLs** :
   ```
   com.wallfit.app://login-callback
   ```

### 4. Modifier AndroidManifest.xml

Le fichier `android/app/src/main/AndroidManifest.xml` doit contenir :

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="W.ALLfit"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            
            <meta-data
              android:name="io.flutter.embedding.android.NormalTheme"
              android:resource="@style/NormalTheme"
              />
            
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
            
            <!-- Deep Link pour OAuth -->
            <intent-filter>
                <action android:name="android.intent.action.VIEW" />
                <category android:name="android.intent.category.DEFAULT" />
                <category android:name="android.intent.category.BROWSABLE" />
                <data android:scheme="com.wallfit.app" />
            </intent-filter>
        </activity>
        
        <!-- ... autres configurations ... -->
    </application>
</manifest>
```

### 5. Permissions Internet

Assurez-vous que `AndroidManifest.xml` contient :

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### 6. Configuration pour l'émulateur

Si vous testez sur un émulateur Android, modifiez `lib/config/supabase_config.dart` :

```dart
static const String apiUrl = 'http://10.0.2.2:5000'; // Pour Android emulator
```

### 7. Build et Test

```bash
flutter clean
flutter pub get
flutter run
```

## 🔍 Vérification

1. Lancez l'application
2. Cliquez sur "Continuer avec Google"
3. Vous devriez être redirigé vers le navigateur pour choisir votre compte Google
4. Après l'authentification, vous serez redirigé vers l'application

## 🐛 Dépannage

### Erreur : "OAuth client not found"
- Vérifiez que le SHA-1 est correctement ajouté dans Google Cloud Console
- Vérifiez que le package name correspond (`com.wallfit.app`)

### Erreur : "Redirect URI mismatch"
- Vérifiez que `com.wallfit.app://login-callback` est dans Supabase
- Vérifiez que le scheme dans `AndroidManifest.xml` correspond

### L'application ne se connecte pas au backend
- Vérifiez que le backend Express est en cours d'exécution
- Pour l'émulateur, utilisez `10.0.2.2` au lieu de `localhost`
- Vérifiez les permissions Internet dans `AndroidManifest.xml`

