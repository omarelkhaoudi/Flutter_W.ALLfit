# 🚀 Déploiement Rapide - 5 Minutes

## Option la Plus Rapide : Vercel (Recommandé)

### Étape 1 : Build l'application
```bash
cd flutter
flutter build web --release
```

### Étape 2 : Déployer sur Vercel

**Méthode 1 : Drag & Drop (Le Plus Rapide)**
1. Aller sur [vercel.com](https://vercel.com)
2. Créer un compte (GitHub/Google - 30 secondes)
3. Cliquer sur "Add New Project"
4. Drag & drop le dossier `build/web` sur Vercel
5. Cliquer sur "Deploy"
6. ✅ Votre lien est prêt : `https://votre-projet.vercel.app`

**Méthode 2 : Avec GitHub (Recommandé pour updates)**
1. Créer un repo GitHub
2. Pusher votre code
3. Sur Vercel, cliquer "Import Project"
4. Sélectionner votre repo GitHub
5. Configuration automatique (le fichier `vercel.json` est déjà créé)
6. Cliquer "Deploy"
7. ✅ Déploiement automatique à chaque push !

---

## 🔧 Configuration OAuth (Important !)

Après avoir obtenu votre lien, configurez :

### 1. Supabase Dashboard
- Aller dans Authentication > URL Configuration
- Ajouter dans "Redirect URLs" : `https://votre-lien.vercel.app/auth/callback`
- Sauvegarder

### 2. Google Cloud Console
- Aller dans APIs & Services > Credentials
- Sélectionner votre OAuth 2.0 Client
- Ajouter dans "Authorized redirect URIs" : `https://votre-lien.vercel.app/auth/callback`
- Sauvegarder

---

## ✅ Votre Application est Live !

**Lien public :** `https://votre-projet.vercel.app`

Vous pouvez maintenant :
- ✅ Partager le lien avec n'importe qui
- ✅ Soumettre sur des plateformes
- ✅ Montrer votre portfolio
- ✅ Tester sur mobile (responsive)

---

## 🎯 Alternative : Netlify (Aussi Rapide)

1. Build : `flutter build web --release`
2. Aller sur [netlify.com](https://netlify.com)
3. Drag & drop le dossier `build/web`
4. ✅ Lien prêt : `https://random-name.netlify.app`

---

## 📱 Test Rapide

Avant de déployer, testez en local :
```bash
flutter run -d chrome
```

Si ça fonctionne en local, ça fonctionnera en production ! 🚀

