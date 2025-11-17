# 🚀 Lancer le Projet React Native

## ⚡ Étapes Rapides

### 1. Installer les dépendances

```bash
cd mobile
npm install
```

### 2. Démarrer Metro Bundler

```bash
npm start
```

### 3. Lancer sur Android

Dans un autre terminal :
```bash
npm run android
```

### 4. Lancer sur iOS (macOS uniquement)

```bash
npm run ios
```

## 📋 Prérequis

- ✅ Node.js >= 18
- ✅ Android Studio (pour Android)
- ✅ Xcode (pour iOS, macOS uniquement)
- ✅ Émulateur Android démarré OU appareil connecté

## 🔧 Configuration

### URL de l'API

Modifiez `src/config/api.ts` selon votre environnement :

- **Émulateur Android** : `http://10.0.2.2:5000`
- **Simulateur iOS** : `http://localhost:5000`
- **Appareil physique** : `http://VOTRE_IP_LOCALE:5000`

### Backend Express

Assurez-vous que le backend Express est démarré sur le port 5000 :

```bash
cd ../backend
npm run dev
```

## ✅ Checklist

- [ ] Node.js installé
- [ ] Dépendances installées (`npm install`)
- [ ] Backend Express démarré
- [ ] Émulateur Android démarré OU appareil connecté
- [ ] URL API configurée correctement

## 🐛 Dépannage

**"Unable to resolve module"**
→ `npm install` puis `npm start -- --reset-cache`

**"Connection refused"**
→ Vérifiez que le backend est démarré et l'URL dans `api.ts`

**"No devices found"**
→ Démarrez un émulateur ou connectez un appareil

---

**Bon développement ! 🚀**
