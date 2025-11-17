# 🔧 Activer le Mode Développeur Windows

## ❌ Erreur: "Building with plugins requires symlink support"

Cette erreur se produit parce que Flutter a besoin de créer des symlinks (liens symboliques) pour les plugins, ce qui nécessite le Mode Développeur sur Windows.

## ✅ Solution

### Méthode 1 : Via les Paramètres Windows (Recommandé)

1. **Ouvrir les paramètres du développeur** :
   ```powershell
   start ms-settings:developers
   ```

2. **Activer le Mode Développeur** :
   - Dans la fenêtre qui s'ouvre, trouvez "Mode développeur" (Developer Mode)
   - Activez le toggle
   - Acceptez l'avertissement si demandé
   - Attendez que Windows configure les paramètres (peut prendre quelques secondes)

3. **Relancer Flutter** :
   ```powershell
   flutter run -d windows
   ```

### Méthode 2 : Via PowerShell (Administrateur)

Si vous préférez activer via PowerShell en tant qu'administrateur :

```powershell
# Ouvrir PowerShell en tant qu'administrateur, puis :
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" -Name "AllowDevelopmentWithoutDevLicense" -Value 1
```

Puis redémarrez votre terminal et relancez Flutter.

### Méthode 3 : Via l'Éditeur de Registre

1. Appuyez sur `Win + R`
2. Tapez `regedit` et appuyez sur Entrée
3. Naviguez vers : `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock`
4. Créez/modifiez la valeur DWORD `AllowDevelopmentWithoutDevLicense` et mettez-la à `1`
5. Redémarrez votre terminal

## ✅ Vérification

Après activation, vérifiez que le mode développeur est activé :

```powershell
# Vérifier dans les paramètres
start ms-settings:developers
```

Le toggle "Mode développeur" doit être activé.

## 🚀 Après Activation

Une fois le mode développeur activé, vous pouvez lancer Flutter :

```powershell
flutter run -d windows
```

## 📚 Pourquoi ?

Flutter utilise des symlinks pour :
- Lier les plugins natifs
- Créer des liens vers les assets
- Gérer les dépendances natives

Windows nécessite le Mode Développeur pour permettre la création de symlinks sans privilèges administrateur.

## ⚠️ Note de Sécurité

Le Mode Développeur permet :
- L'installation d'applications non signées
- L'utilisation de fonctionnalités de développement

C'est sûr pour le développement, mais soyez prudent avec les applications que vous installez.



