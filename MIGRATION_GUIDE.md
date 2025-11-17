# 📱 Guide de Migration Web → Mobile Flutter

Ce guide vous aide à comprendre la migration de votre application Next.js vers Flutter.

## 🔄 Correspondance des fonctionnalités

### Authentification

**Web (Next.js)**
- `src/app/auth/page.tsx` → Utilise `signInWithOAuth` de Supabase
- `src/app/auth/callback/page.tsx` → Gère le callback OAuth

**Mobile (Flutter)**
- `lib/screens/auth/auth_screen.dart` → Écran d'authentification
- `lib/providers/auth_provider.dart` → Gestion de l'état d'authentification
- Utilise `supabase_flutter` avec PKCE

### Navigation

**Web (Next.js)**
- Navigation via `next/link` et `useRouter`
- Navbar horizontale en haut

**Mobile (Flutter)**
- Navigation via `go_router`
- Bottom Navigation Bar (`lib/widgets/bottom_nav_bar.dart`)

### Pages/Écrans

| Web | Mobile |
|-----|--------|
| `src/app/page.tsx` (Landing) | `lib/screens/home/landing_screen.dart` |
| `src/app/dashboard/page.tsx` | `lib/screens/dashboard/dashboard_screen.dart` |
| `src/app/workouts/page.tsx` | `lib/screens/workouts/workouts_screen.dart` |
| `src/app/programs/page.tsx` | `lib/screens/programs/programs_screen.dart` |
| `src/app/goals/page.tsx` | `lib/screens/goals/goals_screen.dart` |
| `src/app/weight/page.tsx` | `lib/screens/weight/weight_screen.dart` |
| `src/app/profile/page.tsx` | `lib/screens/profile/profile_screen.dart` |

### State Management

**Web (Next.js)**
- React Hooks (`useState`, `useEffect`)
- Context API (`NotificationContext`, `ThemeContext`)

**Mobile (Flutter)**
- Provider pattern (`lib/providers/`)
- `ChangeNotifier` pour la gestion d'état

### API Communication

**Web (Next.js)**
- `src/lib/apiClient.ts` → Client API avec fetch

**Mobile (Flutter)**
- `lib/services/api_service.dart` → Service API avec `http` package
- Utilise les mêmes endpoints backend Express

### Modèles de données

**Web (Next.js)**
- `src/types/index.ts` → Types TypeScript

**Mobile (Flutter)**
- `lib/models/` → Classes Dart avec `fromJson`/`toJson`

### Thème

**Web (Next.js)**
- Tailwind CSS avec classes `rose-*`

**Mobile (Flutter)**
- `lib/config/theme.dart` → `ThemeData` avec couleurs rose définies

## 🔧 Différences importantes

### 1. Authentification OAuth

**Web :**
```typescript
await supabase.auth.signInWithOAuth({
  provider: 'google',
  options: { redirectTo: `${window.location.origin}/auth/callback` }
});
```

**Mobile :**
```dart
await _supabase.auth.signInWithOAuth(
  OAuthProvider.google,
  redirectTo: 'com.wallfit.app://login-callback',
  authScreenLaunchMode: LaunchMode.externalApplication,
);
```

### 2. Stockage local

**Web :**
- `localStorage` pour le `code_verifier` PKCE

**Mobile :**
- Géré automatiquement par `supabase_flutter`

### 3. Navigation

**Web :**
```typescript
router.push('/dashboard');
```

**Mobile :**
```dart
context.go('/dashboard');
```

### 4. Appels API

**Web :**
```typescript
const response = await fetch(`${API_URL}/api/workouts`, {
  headers: { 'Authorization': `Bearer ${token}` }
});
```

**Mobile :**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/api/workouts'),
  headers: await _getHeaders(),
);
```

## 📦 Dépendances principales

### Web (package.json)
- `@supabase/supabase-js`
- `next`
- `react`
- `react-dom`

### Mobile (pubspec.yaml)
- `supabase_flutter`
- `provider`
- `go_router`
- `http`

## 🎨 UI Components

### Web
- Composants React personnalisés dans `src/components/ui/`
- Tailwind CSS pour le styling

### Mobile
- Widgets Flutter Material Design
- Thème personnalisé dans `lib/config/theme.dart`

## 🚀 Prochaines étapes

1. **Tester l'authentification Google OAuth**
   - Configurer les redirect URIs dans Supabase
   - Configurer Google Cloud Console pour mobile

2. **Tester la connexion au backend**
   - Vérifier que l'API backend est accessible depuis l'émulateur/device
   - Ajuster l'URL dans `supabase_config.dart`

3. **Ajouter les fonctionnalités manquantes**
   - Formulaires complets pour Goals
   - Édition de profil
   - Détails des programmes

4. **Optimiser pour mobile**
   - Ajouter des animations
   - Améliorer l'UX mobile
   - Ajouter le pull-to-refresh partout

5. **Tests**
   - Tests unitaires pour les providers
   - Tests d'intégration pour les écrans

## 📝 Notes

- Le backend Express reste le même, aucune modification nécessaire
- Supabase est utilisé de la même manière, juste avec le package Flutter
- Les modèles de données sont identiques, juste convertis en Dart

