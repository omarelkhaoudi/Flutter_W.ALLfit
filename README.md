# 🏋️ W.ALLfit - Application Mobile de Fitness

Application Flutter complète pour suivre vos entraînements, objectifs, poids et progression.

## ✨ Fonctionnalités

- 🔐 **Authentification** : Email/Password et OAuth Google
- 💪 **Entraînements** : Suivi des séances avec statistiques
- 🎯 **Objectifs** : Définir et suivre vos objectifs fitness
- ⚖️ **Poids** : Historique avec graphiques d'évolution
- 📊 **Dashboard** : Vue d'ensemble avec graphiques hebdomadaires
- 📱 **Programmes** : Programmes d'entraînement prédéfinis
- 👤 **Profil** : Gestion du profil utilisateur avec statistiques

## 🚀 Démarrage Rapide

### Prérequis
- Flutter SDK (>=3.0.0)
- Dart SDK
- Compte Supabase
- Compte Google Cloud (pour OAuth)

### Installation

1. **Cloner le repository**
   ```bash
   git clone https://github.com/omarelkhaoudi/Flutter_W.ALLfit.git
   cd Flutter_W.ALLfit/flutter
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer Supabase**
   - Créer un projet sur [Supabase](https://supabase.com)
   - Mettre à jour `lib/config/supabase_config.dart` avec vos credentials

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📱 Plateformes Supportées

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows (en développement)

## 🛠️ Technologies Utilisées

- **Flutter** : Framework de développement
- **Supabase** : Backend as a Service (Auth, Database)
- **Provider** : Gestion d'état
- **go_router** : Navigation déclarative
- **fl_chart** : Graphiques et visualisations
- **intl** : Internationalisation

## 📁 Structure du Projet

```
lib/
├── config/          # Configuration (Supabase, API)
├── models/          # Modèles de données
├── providers/       # State management (Provider)
├── routes/          # Configuration de navigation
├── screens/         # Écrans de l'application
│   ├── auth/       # Authentification
│   ├── dashboard/  # Tableau de bord
│   ├── workouts/   # Entraînements
│   ├── goals/      # Objectifs
│   ├── weight/     # Poids
│   ├── profile/    # Profil
│   └── programs/   # Programmes
└── services/        # Services (API, Auth, etc.)
```

## 🌐 Déploiement

### Web (Vercel - Recommandé)
```bash
flutter build web --release
# Déployer le dossier build/web sur Vercel
```

Voir `DEPLOIEMENT_RAPIDE.md` pour les instructions complètes.

## 📚 Documentation

- `ENTRETIEN_TECHNIQUE.md` : Questions techniques sur le projet
- `QUESTIONS_FREQUENTES_ENTRETIEN.md` : Questions fréquentes Flutter
- `GUIDE_DEPLOIEMENT.md` : Guide complet de déploiement
- `GOOGLE_OAUTH_SETUP.md` : Configuration OAuth Google

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à ouvrir une issue ou une pull request.

## 📄 Licence

Ce projet est sous licence MIT.

## 👤 Auteur

**Omar El Khaoudi**

- GitHub: [@omarelkhaoudi](https://github.com/omarelkhaoudi)

## 🙏 Remerciements

- Flutter Team
- Supabase Team
- Tous les contributeurs des packages utilisés

---

⭐ Si ce projet vous a aidé, n'hésitez pas à lui donner une étoile !
