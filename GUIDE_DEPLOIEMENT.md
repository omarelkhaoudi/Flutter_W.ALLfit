# Guide de Déploiement - W.ALLfit

## 🚀 Options de Déploiement Rapide

### Option 1 : Firebase Hosting (Recommandé pour Flutter) ⭐

**Avantages :**
- ✅ Gratuit
- ✅ Optimisé pour Flutter
- ✅ CDN global
- ✅ HTTPS automatique
- ✅ Facile à configurer

**Étapes :**

1. **Installer Firebase CLI**
   ```bash
   npm install -g firebase-tools
   ```

2. **Se connecter à Firebase**
   ```bash
   firebase login
   ```

3. **Initialiser Firebase dans le projet**
   ```bash
   cd flutter
   firebase init hosting
   ```
   - Sélectionnez "Use an existing project" ou créez-en un nouveau
   - Public directory : `build/web`
   - Configure as single-page app : `Yes`
   - Set up automatic builds : `No`

4. **Build l'application web**
   ```bash
   flutter build web --release
   ```

5. **Déployer**
   ```bash
   firebase deploy --only hosting
   ```

6. **Votre lien sera** : `https://votre-projet-id.web.app`

---

### Option 2 : Vercel (Le Plus Rapide) ⚡

**Avantages :**
- ✅ Gratuit
- ✅ Déploiement en 2 minutes
- ✅ CDN global
- ✅ HTTPS automatique
- ✅ Pas besoin de CLI

**Étapes :**

1. **Build l'application**
   ```bash
   cd flutter
   flutter build web --release
   ```

2. **Aller sur [vercel.com](https://vercel.com)**
   - Créer un compte (GitHub/Google)
   - Cliquer sur "New Project"
   - Importer depuis GitHub OU drag & drop le dossier `build/web`

3. **Configuration Vercel**
   - Root Directory : `build/web`
   - Framework Preset : Other
   - Build Command : (laisser vide, déjà buildé)
   - Output Directory : `.`

4. **Déployer**
   - Cliquer sur "Deploy"
   - Votre lien sera : `https://votre-projet.vercel.app`

**Avec GitHub (Recommandé) :**

1. **Créer un fichier `vercel.json`** dans le dossier `flutter` :
   ```json
   {
     "buildCommand": "flutter build web --release",
     "outputDirectory": "build/web",
     "framework": null
   }
   ```

2. **Pusher sur GitHub**
3. **Importer le repo sur Vercel**
4. **Déploiement automatique à chaque push !**

---

### Option 3 : Netlify (Très Simple) 🎯

**Avantages :**
- ✅ Gratuit
- ✅ Drag & drop
- ✅ CDN global
- ✅ HTTPS automatique

**Étapes :**

1. **Build l'application**
   ```bash
   cd flutter
   flutter build web --release
   ```

2. **Aller sur [netlify.com](https://netlify.com)**
   - Créer un compte
   - Drag & drop le dossier `build/web` sur Netlify

3. **Votre lien sera** : `https://random-name.netlify.app`

**Avec GitHub (Recommandé) :**

1. **Créer un fichier `netlify.toml`** dans le dossier `flutter` :
   ```toml
   [build]
     command = "flutter build web --release"
     publish = "build/web"
   ```

2. **Pusher sur GitHub**
3. **Connecter le repo sur Netlify**
4. **Déploiement automatique !**

---

### Option 4 : GitHub Pages (Gratuit avec GitHub) 📦

**Avantages :**
- ✅ Gratuit
- ✅ Intégré avec GitHub
- ✅ HTTPS automatique

**Étapes :**

1. **Build l'application**
   ```bash
   cd flutter
   flutter build web --release
   ```

2. **Créer un repo GitHub** (si pas déjà fait)

3. **Créer un dossier `docs` ou `gh-pages`**
   ```bash
   cp -r build/web docs
   ```

4. **Pusher sur GitHub**
   ```bash
   git add docs
   git commit -m "Deploy to GitHub Pages"
   git push
   ```

5. **Configurer GitHub Pages**
   - Aller dans Settings > Pages
   - Source : `docs` ou `gh-pages` branch
   - Votre lien sera : `https://votre-username.github.io/votre-repo/`

---

## 🎯 Recommandation : Vercel (Le Plus Rapide)

Pour une soumission rapide, je recommande **Vercel** car :
- ⚡ Déploiement en 2 minutes
- 🎨 Interface simple
- 🔄 Déploiement automatique avec GitHub
- 📱 Lien accessible partout

---

## 📝 Checklist Avant Déploiement

- [ ] Vérifier que l'app fonctionne en local : `flutter run -d chrome`
- [ ] Tester l'authentification OAuth (configurer les redirect URLs)
- [ ] Vérifier les variables d'environnement Supabase
- [ ] Tester sur mobile (responsive)
- [ ] Optimiser les images
- [ ] Vérifier les performances

---

## 🔧 Configuration OAuth pour le Web

**Important :** Après déploiement, mettre à jour les URLs de redirection dans :

1. **Supabase Dashboard** :
   - Authentication > URL Configuration
   - Ajouter : `https://votre-lien.vercel.app/auth/callback`

2. **Google Cloud Console** :
   - APIs & Services > Credentials
   - Ajouter : `https://votre-lien.vercel.app/auth/callback`

---

## 🚨 Problèmes Courants

### Erreur : "Failed to load resource"
- Vérifier que `flutter build web --release` a réussi
- Vérifier que tous les assets sont dans `build/web`

### OAuth ne fonctionne pas
- Vérifier les redirect URLs dans Supabase et Google Cloud Console
- Vérifier que l'URL de déploiement est en HTTPS

### L'app est blanche
- Vérifier la console du navigateur (F12)
- Vérifier que Supabase est bien configuré

---

## 📱 Déploiement Mobile (Optionnel)

Si vous voulez aussi déployer sur mobile :

### Android (Google Play Store)
```bash
flutter build appbundle --release
# Uploader le fichier .aab sur Google Play Console
```

### iOS (App Store)
```bash
flutter build ios --release
# Utiliser Xcode pour uploader sur App Store Connect
```

---

## 🎉 Après le Déploiement

Une fois déployé, vous aurez :
- ✅ Un lien public accessible partout
- ✅ HTTPS automatique
- ✅ Performance optimisée
- ✅ Prêt pour soumission !

**Exemple de lien :** `https://wallfit-app.vercel.app`

