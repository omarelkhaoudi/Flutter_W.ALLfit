# 🚀 Pousser le Projet sur GitHub

## 📋 Étapes pour Pousser sur GitHub

### 1️⃣ Vérifier que Git est installé
```powershell
git --version
```

### 2️⃣ Aller dans le dossier flutter
```powershell
cd flutter
```

### 3️⃣ Initialiser Git (si pas déjà fait)
```powershell
git init
```

### 4️⃣ Ajouter tous les fichiers
```powershell
git add .
```

### 5️⃣ Faire le premier commit
```powershell
git commit -m "Initial commit: W.ALLfit Flutter app"
```

### 6️⃣ Renommer la branche en main (si nécessaire)
```powershell
git branch -M main
```

### 7️⃣ Ajouter le remote GitHub
```powershell
git remote add origin https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
```

### 8️⃣ Pousser sur GitHub
```powershell
git push -u origin main
```

---

## ⚡ Script Automatique

J'ai créé un script `push_github.ps1` que vous pouvez exécuter :

```powershell
.\push_github.ps1
```

---

## 🔐 Si vous avez besoin d'authentification

### Option 1 : Personal Access Token (Recommandé)
1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. Générer un nouveau token avec les permissions `repo`
3. Utiliser le token comme mot de passe lors du push

### Option 2 : SSH
```powershell
git remote set-url origin git@github.com:omarelkhaoudi/Flutter_W.ALLfit.git
```

---

## ✅ Vérification

Après le push, vérifiez sur GitHub :
- Tous les fichiers sont présents
- Le README s'affiche correctement
- Les fichiers sensibles (.env, etc.) ne sont pas commités

---

## 📝 Commandes Complètes (Copier-Coller)

```powershell
cd flutter
git init
git add .
git commit -m "Initial commit: W.ALLfit Flutter app"
git branch -M main
git remote add origin https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
git push -u origin main
```

---

## 🚨 Si vous avez déjà un repo Git

Si vous avez déjà initialisé Git ailleurs, utilisez :

```powershell
cd flutter
git remote remove origin  # Si remote existe déjà
git remote add origin https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
git branch -M main
git push -u origin main
```

