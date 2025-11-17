# Questions d'Entretien Technique - Projet W.ALLfit Flutter

## 1. Architecture et Structure du Projet

### Q: Pourquoi avez-vous choisi d'utiliser Provider pour la gestion d'état plutôt que setState partout ?

**Réponse :**
J'ai choisi Provider pour plusieurs raisons :
- **Séparation des responsabilités** : La logique métier (AuthProvider) est séparée de l'UI
- **Réactivité** : Les widgets s'actualisent automatiquement via `notifyListeners()` sans avoir besoin de passer des callbacks
- **Performance** : Seuls les widgets qui écoutent le provider se reconstruisent, pas toute l'arborescence
- **Testabilité** : Plus facile de tester la logique métier indépendamment de l'UI
- **Réutilisabilité** : Le même provider peut être utilisé dans plusieurs écrans

Dans mon projet, `AuthProvider` gère l'état d'authentification et tous les écrans peuvent y accéder via `Provider.of<AuthProvider>(context)`.

---

### Q: Expliquez votre architecture de navigation avec go_router. Pourquoi ce choix ?

**Réponse :**
J'utilise `go_router` pour une navigation déclarative et type-safe :

```dart
// Dans app_router.dart
redirect: (context, state) {
  final authProvider = Provider.of<AuthProvider>(context, listen: false);
  final isAuthenticated = authProvider.isAuthenticated;
  final isAuthRoute = state.matchedLocation == '/auth';

  if (!isAuthenticated && !isAuthRoute) {
    return '/auth';  // Redirection vers auth si non connecté
  }
  if (isAuthenticated && isAuthRoute) {
    return '/dashboard';  // Redirection vers dashboard si connecté
  }
  return null;
}
```

**Avantages :**
- **Protection des routes** : La logique de redirection est centralisée dans le router
- **Deep linking** : Support natif pour les URLs profondes
- **Type safety** : Les routes sont définies de manière déclarative
- **Gestion d'état** : Le router peut accéder au contexte et aux providers

---

## 2. Authentification et Supabase

### Q: Comment fonctionne l'authentification OAuth Google sur mobile dans votre application ?

**Réponse :**
L'authentification OAuth utilise le flux PKCE (Proof Key for Code Exchange) :

```dart
// Dans auth_service.dart
if (kIsWeb) {
  await _supabase.auth.signInWithOAuth(
    OAuthProvider.google,
    redirectTo: 'http://localhost:3000/auth/callback',
  );
} else {
  // Mobile avec deep link
  await _supabase.auth.signInWithOAuth(
    OAuthProvider.google,
    redirectTo: 'com.wallfit.mobile://login-callback',
    authScreenLaunchMode: LaunchMode.externalApplication,
  );
}
```

**Flux complet :**
1. L'utilisateur clique sur "Continuer avec Google"
2. L'app ouvre le navigateur externe pour l'authentification Google
3. Google redirige vers `com.wallfit.mobile://login-callback` (deep link)
4. Le système d'exploitation ouvre l'app avec le token
5. Supabase Flutter intercepte le callback et complète l'authentification
6. `AuthProvider` écoute les changements via `onAuthStateChange` et met à jour l'état

**Configuration requise :**
- Deep link configuré dans `AndroidManifest.xml` : `com.wallfit.mobile://login-callback`
- URL de redirection enregistrée dans Google Cloud Console
- URL de redirection configurée dans Supabase Dashboard

---

### Q: Comment gérez-vous la persistance de session et le rafraîchissement automatique des tokens ?

**Réponse :**
Dans `main.dart`, j'ai configuré Supabase avec :

```dart
authOptions: const FlutterAuthClientOptions(
  authFlowType: AuthFlowType.pkce,
  autoRefreshToken: true,  // Rafraîchissement automatique
),
```

**Fonctionnement :**
- **Persistance** : Supabase stocke automatiquement la session dans le stockage sécurisé de l'appareil
- **Auto-refresh** : Les tokens sont rafraîchis automatiquement avant expiration
- **Récupération au démarrage** : Dans `AuthProvider._init()`, je vérifie `currentSession` pour restaurer l'état

```dart
Future<void> _init() async {
  final session = Supabase.instance.client.auth.currentSession;
  if (session != null) {
    await _loadUser();  // Restaure l'utilisateur si session valide
  }
  
  // Écoute les changements d'authentification
  Supabase.instance.client.auth.onAuthStateChange.listen((data) {
    // Gère les événements signedIn/signedOut
  });
}
```

---

## 3. Gestion d'État et Providers

### Q: Expliquez comment votre AuthProvider gère l'état d'authentification.

**Réponse :**
`AuthProvider` suit le pattern ChangeNotifier :

```dart
class AuthProvider extends ChangeNotifier {
  models.User? _user;
  bool _isLoading = false;
  String? _error;
  
  bool get isAuthenticated => _user != null;
  
  Future<void> signInWithEmail(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();  // Notifie les widgets
    
    try {
      await _authService.signInWithEmail(email, password);
      await _loadUser();
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();  // Notifie à nouveau
    }
  }
}
```

**Points clés :**
- **Encapsulation** : Les variables privées (`_user`, `_isLoading`) sont accessibles via des getters
- **Réactivité** : `notifyListeners()` déclenche la reconstruction des widgets qui écoutent
- **Gestion d'erreurs** : Les erreurs sont stockées dans `_error` et affichées dans l'UI
- **Écoute des événements** : `onAuthStateChange` permet de réagir aux changements d'authentification même depuis d'autres sources

---

## 4. Services et Séparation des Responsabilités

### Q: Pourquoi avez-vous séparé AuthService et AuthProvider ?

**Réponse :**
Cette séparation suit le principe de responsabilité unique :

**AuthService** (Couche d'accès aux données) :
- Gère uniquement les appels à l'API Supabase
- Pas de logique métier
- Retourne des exceptions brutes
- Réutilisable dans différents contextes

**AuthProvider** (Couche de présentation) :
- Gère l'état de l'UI (loading, erreurs)
- Appelle AuthService
- Notifie les widgets via `notifyListeners()`
- Formate les erreurs pour l'utilisateur

**Avantages :**
- **Testabilité** : On peut tester AuthService indépendamment
- **Réutilisabilité** : AuthService peut être utilisé sans Provider
- **Maintenabilité** : Changements dans Supabase n'affectent que AuthService
- **Séparation claire** : Business logic vs UI state

---

### Q: Comment gérez-vous les erreurs dans vos services ?

**Réponse :**
J'utilise une approche en deux couches :

**Dans AuthService** (exceptions techniques) :
```dart
catch (e) {
  if (e.toString().contains('Invalid login credentials')) {
    throw Exception('Email ou mot de passe incorrect');
  }
  throw Exception('Erreur lors de la connexion: ${e.toString()}');
}
```

**Dans AuthProvider** (formatage pour l'UI) :
```dart
catch (e) {
  _error = e.toString().replaceAll('Exception: ', '');
  rethrow;  // Permet au widget de gérer l'erreur
}
```

**Dans les widgets** :
```dart
if (authProvider.error != null) {
  Text(authProvider.error!)  // Affichage utilisateur-friendly
}
```

Cette approche permet :
- Messages d'erreur clairs pour l'utilisateur
- Détails techniques pour le debugging
- Gestion centralisée des erreurs

---

## 5. UI/UX et Performance

### Q: Comment optimisez-vous les performances avec les listes d'entraînements ?

**Réponse :**
J'utilise `ListView.builder` pour le lazy loading :

```dart
ListView.builder(
  itemCount: _filteredWorkouts.length,
  itemBuilder: (context, index) {
    return _buildWorkoutCard(context, _filteredWorkouts[index]);
  },
)
```

**Avantages :**
- **Lazy loading** : Seuls les widgets visibles sont construits
- **Performance** : Avec 1000 entraînements, seuls ~10 widgets sont en mémoire
- **Scroll fluide** : Pas de lag même avec beaucoup de données

**Optimisations supplémentaires :**
- **Filtrage côté client** : `_filteredWorkouts` évite de reconstruire toute la liste
- **Const constructors** : Utilisation de `const` où possible pour éviter les rebuilds
- **RefreshIndicator** : Pull-to-refresh pour recharger les données

---

### Q: Pourquoi utilisez-vous fl_chart plutôt que les graphiques natifs ?

**Réponse :**
`fl_chart` offre plusieurs avantages :

**Fonctionnalités avancées :**
- Graphiques interactifs (tooltips, animations)
- Support de multiples types (line, bar, pie)
- Personnalisation poussée (gradients, couleurs, animations)

**Dans mon projet :**
```dart
LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: chartData.map((e) => FlSpot(...)).toList(),
        isCurved: true,  // Lignes courbes
        belowBarData: BarAreaData(show: true),  // Zone remplie
      ),
    ],
  ),
)
```

**Avantages spécifiques :**
- Animations fluides lors du chargement
- Tooltips interactifs au survol
- Support du dark mode natif
- Performance optimisée pour mobile

---

## 6. Gestion des Données

### Q: Comment gérez-vous la synchronisation des données avec Supabase ?

**Réponse :**
J'utilise un pattern CRUD classique avec Supabase :

**Lecture (Fetch) :**
```dart
Future<List<Workout>> fetchWorkouts() async {
  final user = _supabase.auth.currentUser;
  final response = await _supabase
      .from('workouts')
      .select('*')
      .eq('user_id', user.id)
      .order('created_at', ascending: false);
  
  return (response as List).map((json) => Workout.fromJson(json)).toList();
}
```

**Création (Insert) :**
```dart
Future<Workout> addWorkout(String type, int duration, int calories) async {
  final response = await _supabase
      .from('workouts')
      .insert({
        'user_id': user.id,
        'type': type,
        'duration': duration,
        'calories': calories,
      })
      .select()
      .single();
  
  return Workout.fromJson(response);
}
```

**Mise à jour (Update) :**
```dart
Future<void> updateWorkout(String id, String type, int duration, int calories) async {
  await _supabase
      .from('workouts')
      .update({
        'type': type,
        'duration': duration,
        'calories': calories,
      })
      .eq('id', id);
}
```

**Points importants :**
- **Isolation des données** : `eq('user_id', user.id)` garantit que chaque utilisateur voit uniquement ses données
- **Row Level Security (RLS)** : Supabase applique des politiques de sécurité au niveau de la base
- **Transactions implicites** : Supabase gère automatiquement la cohérence des données

---

### Q: Comment gérez-vous les cas où l'utilisateur n'a pas de connexion Internet ?

**Réponse :**
Actuellement, l'app affiche une erreur si la connexion échoue. Pour améliorer :

**Stratégie actuelle :**
```dart
try {
  final workouts = await _workoutService.fetchWorkouts();
  setState(() => _workouts = workouts);
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Erreur: ${e.toString()}')),
  );
}
```

**Améliorations possibles :**
1. **Cache local** : Utiliser `shared_preferences` ou `hive` pour stocker les données
2. **Queue de synchronisation** : Stocker les modifications locales et les synchroniser quand la connexion revient
3. **Mode offline** : Détecter la connexion avec `connectivity_plus` et afficher un indicateur
4. **Retry automatique** : Implémenter une logique de retry avec exponential backoff

---

## 7. Internationalisation et Localisation

### Q: Pourquoi avez-vous initialisé le formatage de date pour 'fr_FR' dans main.dart ?

**Réponse :**
J'utilise `DateFormat` avec la locale française dans plusieurs écrans :

```dart
// Dans main.dart
await initializeDateFormatting('fr_FR', null);
```

**Utilisation :**
```dart
DateFormat('dd MMMM yyyy', 'fr_FR').format(workout.createdAt)
// Résultat : "15 janvier 2024" au lieu de "January 15, 2024"
```

**Pourquoi c'est nécessaire :**
- `intl` ne charge pas automatiquement toutes les locales pour économiser la taille de l'app
- `initializeDateFormatting` charge les données de formatage pour la locale spécifiée
- Sans cette initialisation, on obtient `LocaleDataException`

**Alternative :**
On pourrait utiliser `DateFormat.yMMMMd('fr_FR')` mais l'initialisation est nécessaire de toute façon.

---

## 8. Navigation et Deep Linking

### Q: Comment fonctionne la protection des routes dans votre application ?

**Réponse :**
La protection est gérée dans `app_router.dart` via la fonction `redirect` :

```dart
redirect: (context, state) {
  final authProvider = Provider.of<AuthProvider>(context, listen: false);
  final isAuthenticated = authProvider.isAuthenticated;
  final isAuthRoute = state.matchedLocation == '/auth';

  // Si non authentifié et pas sur /auth → rediriger vers /auth
  if (!isAuthenticated && !isAuthRoute) {
    return '/auth';
  }
  
  // Si authentifié et sur /auth → rediriger vers /dashboard
  if (isAuthenticated && isAuthRoute) {
    return '/dashboard';
  }
  
  return null;  // Pas de redirection
}
```

**Avantages :**
- **Centralisé** : Toute la logique de protection est en un seul endroit
- **Automatique** : Fonctionne pour toutes les routes
- **Réactif** : Se met à jour automatiquement quand l'état d'authentification change

**Cas d'usage :**
- Utilisateur non connecté essaie d'accéder à `/dashboard` → redirigé vers `/auth`
- Utilisateur connecté essaie d'accéder à `/auth` → redirigé vers `/dashboard`
- Deep link vers une route protégée → redirection automatique

---

## 9. Gestion des Formulaires

### Q: Pourquoi utilisez-vous showModalBottomSheet plutôt que showDialog pour les formulaires ?

**Réponse :**
`showModalBottomSheet` offre une meilleure UX sur mobile :

**Avantages :**
- **Convention mobile** : Les formulaires en bas de l'écran sont une convention iOS/Android
- **Meilleure ergonomie** : Plus facile d'accès avec le pouce
- **Design moderne** : S'intègre mieux avec Material Design 3
- **Gestion du clavier** : Meilleure gestion de l'espace avec `MediaQuery.of(context).viewInsets.bottom`

**Dans mon code :**
```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,  // Permet le scroll si le clavier est ouvert
  backgroundColor: Colors.transparent,
  builder: (context) => Container(
    padding: EdgeInsets.only(
      bottom: MediaQuery.of(context).viewInsets.bottom,  // Évite que le clavier cache les champs
    ),
  ),
)
```

**Cas d'usage :**
- Ajout/modification d'entraînement
- Création d'objectif
- Ajout de poids

---

## 10. Tests et Qualité

### Q: Comment testeriez-vous votre AuthProvider ?

**Réponse :**
Avec `flutter_test` et des mocks :

```dart
void main() {
  group('AuthProvider', () {
    test('signInWithEmail should set user when successful', () async {
      // Arrange
      final mockAuthService = MockAuthService();
      final provider = AuthProvider();
      provider._authService = mockAuthService;
      
      when(mockAuthService.signInWithEmail(any, any))
          .thenAnswer((_) async => Future.value());
      
      // Act
      await provider.signInWithEmail('test@test.com', 'password');
      
      // Assert
      expect(provider.isAuthenticated, isTrue);
      expect(provider.user, isNotNull);
      expect(provider.isLoading, isFalse);
    });
    
    test('signInWithEmail should set error when failed', () async {
      // Arrange
      final mockAuthService = MockAuthService();
      final provider = AuthProvider();
      
      when(mockAuthService.signInWithEmail(any, any))
          .thenThrow(Exception('Invalid credentials'));
      
      // Act
      await provider.signInWithEmail('test@test.com', 'wrong');
      
      // Assert
      expect(provider.error, isNotNull);
      expect(provider.isAuthenticated, isFalse);
    });
  });
}
```

**Points à tester :**
- États de chargement
- Gestion des erreurs
- Mise à jour de l'utilisateur
- Écoute des événements d'authentification

---

## 11. Performance et Optimisation

### Q: Quelles optimisations avez-vous mises en place pour améliorer les performances ?

**Réponse :**

**1. Lazy Loading avec ListView.builder**
```dart
ListView.builder(
  itemCount: _workouts.length,
  itemBuilder: (context, index) => _buildWorkoutCard(_workouts[index]),
)
```

**2. Const Constructors**
```dart
const SizedBox(height: 16)  // Évite les rebuilds inutiles
```

**3. Filtrage côté client**
```dart
List<Workout> _filteredWorkouts = [];
void _applyFilters() {
  _filteredWorkouts = _workouts.where((w) => ...).toList();
}
```

**4. RefreshIndicator au lieu de recharger automatiquement**
```dart
RefreshIndicator(
  onRefresh: _loadWorkouts,  // Pull-to-refresh
  child: ListView.builder(...),
)
```

**5. Provider avec listen: false**
```dart
Provider.of<AuthProvider>(context, listen: false)  // Évite les rebuilds
```

**6. Initialisation asynchrone**
```dart
@override
void initState() {
  super.initState();
  _loadWorkouts();  // Charge les données après le premier build
}
```

---

## 12. Sécurité

### Q: Comment sécurisez-vous les données utilisateur dans votre application ?

**Réponse :**

**1. Authentification Supabase**
- Tokens JWT stockés de manière sécurisée
- Auto-refresh des tokens
- PKCE pour OAuth (protection contre les attaques)

**2. Row Level Security (RLS)**
- Chaque requête filtre par `user_id`
- Supabase applique des politiques au niveau de la base de données
- Impossible d'accéder aux données d'un autre utilisateur

**3. Isolation des données**
```dart
.eq('user_id', user.id)  // Filtre automatique par utilisateur
```

**4. Validation côté client et serveur**
- Validation des inputs dans les formulaires
- Validation supplémentaire côté Supabase avec les contraintes de table

**5. Pas de stockage de mots de passe**
- OAuth pour Google (pas de mot de passe stocké)
- Supabase gère le hachage des mots de passe

---

## 13. Architecture et Scalabilité

### Q: Comment structureriez-vous l'application si elle devait gérer 10 000 utilisateurs simultanés ?

**Réponse :**

**1. Pagination des données**
```dart
Future<List<Workout>> fetchWorkouts({int page = 0, int limit = 20}) async {
  return await _supabase
      .from('workouts')
      .select('*')
      .eq('user_id', user.id)
      .range(page * limit, (page + 1) * limit - 1)
      .order('created_at', ascending: false);
}
```

**2. Cache local**
- Utiliser `hive` ou `isar` pour le cache local
- Synchronisation incrémentale

**3. Optimisation des requêtes**
- Index sur `user_id` et `created_at` dans Supabase
- Requêtes optimisées avec `select()` spécifique au lieu de `*`

**4. Lazy loading agressif**
- Charger uniquement les données visibles
- Précharger la page suivante en arrière-plan

**5. Optimisation des images**
- Compression des avatars
- Lazy loading des images avec `cached_network_image`

**6. Monitoring**
- Intégrer Firebase Analytics ou Sentry
- Surveiller les performances avec Supabase Dashboard

---

## 14. Défis Techniques Rencontrés

### Q: Quels défis techniques avez-vous rencontrés et comment les avez-vous résolus ?

**Réponse :**

**1. OAuth sur mobile avec deep links**
- **Défi** : Configuration complexe des deep links
- **Solution** : Configuration dans `AndroidManifest.xml` et utilisation de `url_launcher`
- **Apprentissage** : Comprendre le flux PKCE et les redirects

**2. Initialisation de la locale française**
- **Défi** : `LocaleDataException` au runtime
- **Solution** : Ajout de `initializeDateFormatting('fr_FR', null)` dans `main.dart`
- **Apprentissage** : `intl` ne charge pas toutes les locales par défaut

**3. Gestion d'état avec Provider**
- **Défi** : Éviter les rebuilds inutiles
- **Solution** : Utiliser `listen: false` quand on n'a pas besoin d'écouter les changements
- **Apprentissage** : Comprendre quand utiliser `Provider.of` vs `Consumer`

**4. Paramètres incorrects dans TextField**
- **Défi** : `keyboardType` dans `InputDecoration` au lieu de `TextField`
- **Solution** : Déplacer les paramètres vers le widget `TextField`
- **Apprentissage** : Distinguer les paramètres de `TextField` vs `InputDecoration`

---

## 15. Améliorations Futures

### Q: Quelles améliorations apporteriez-vous à l'application ?

**Réponse :**

**1. Mode hors ligne**
- Cache local avec `hive` ou `isar`
- Queue de synchronisation pour les modifications
- Indicateur de statut de connexion

**2. Notifications push**
- Rappels d'entraînements
- Notifications de progression des objectifs
- Intégration avec Firebase Cloud Messaging

**3. Social features**
- Partage d'entraînements
- Défis entre amis
- Leaderboard

**4. Analytics**
- Suivi des habitudes d'entraînement
- Statistiques avancées
- Graphiques de progression

**5. Tests**
- Tests unitaires pour les services
- Tests d'intégration pour les flows critiques
- Tests widget pour les composants UI

**6. Performance**
- Pagination pour les grandes listes
- Optimisation des images
- Lazy loading des écrans

**7. Accessibilité**
- Support des lecteurs d'écran
- Contraste amélioré
- Tailles de police ajustables

---

## Points Clés à Retenir

1. **Architecture claire** : Séparation Services/Providers/Widgets
2. **Sécurité** : RLS, authentification robuste, isolation des données
3. **Performance** : Lazy loading, const constructors, filtrage optimisé
4. **UX** : Bottom sheets, animations, dark mode
5. **Maintenabilité** : Code modulaire, gestion d'erreurs centralisée
6. **Scalabilité** : Architecture prête pour la croissance

