# 🚀 Déploiement en 3 Étapes

## ⚡ Méthode la Plus Rapide (5 minutes)

### 1️⃣ Build l'application
```powershell
.\deploy.ps1
```
Ou manuellement :
```bash
flutter build web --release
```

### 2️⃣ Déployer sur Vercel
1. Aller sur **[vercel.com](https://vercel.com)**
2. Créer un compte (gratuit, 30 secondes)
3. Cliquer sur **"Add New Project"**
4. **Drag & drop** le dossier `build/web`
5. Cliquer sur **"Deploy"**
6. ✅ **Votre lien est prêt !** `https://votre-projet.vercel.app`

### 3️⃣ Configurer OAuth (Important !)

Après avoir obtenu votre lien, ajoutez-le dans :

**Supabase Dashboard :**
- Authentication > URL Configuration
- Redirect URLs : `https://votre-lien.vercel.app/auth/callback`

**Google Cloud Console :**
- APIs & Services > Credentials
- Authorized redirect URIs : `https://votre-lien.vercel.app/auth/callback`

---

## 📱 Votre Application est Live !

**Lien public :** `https://votre-projet.vercel.app`

✅ Accessible partout  
✅ HTTPS automatique  
✅ Prêt pour soumission  

---

## 🎯 Alternatives

### Netlify (Aussi rapide)
1. Build : `flutter build web --release`
2. Aller sur [netlify.com](https://netlify.com)
3. Drag & drop `build/web`
4. ✅ Lien prêt !

### Firebase Hosting
```bash
firebase login
firebase init hosting
firebase deploy --only hosting
```

---

## 📖 Documentation Complète

Voir `DEPLOIEMENT_RAPIDE.md` pour plus de détails.

