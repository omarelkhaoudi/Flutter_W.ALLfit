# Questions les Plus Fréquentes en Entretien Flutter

## 🎯 Questions Fondamentales (100% des entretiens)

### 1. Quelle est la différence entre StatelessWidget et StatefulWidget ?

**Réponse :**
- **StatelessWidget** : Widget immuable qui ne change jamais après sa création. Utilisé pour les UI statiques.
  ```dart
  class MyWidget extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return Text('Hello');
    }
  }
  ```

- **StatefulWidget** : Widget qui peut changer d'état au cours de son cycle de vie. Utilisé quand on a besoin de `setState()`.
  ```dart
  class CounterWidget extends StatefulWidget {
    @override
    _CounterWidgetState createState() => _CounterWidgetState();
  }
  
  class _CounterWidgetState extends State<CounterWidget> {
    int _count = 0;
    
    void _increment() {
      setState(() {
        _count++;
      });
    }
  }
  ```

**Quand utiliser chacun ?**
- StatelessWidget : Text, Icon, Image, Container (sans état)
- StatefulWidget : Formulaires, compteurs, listes avec état local

---

### 2. Expliquez le cycle de vie d'un StatefulWidget

**Réponse :**
1. **createState()** : Crée l'objet State
2. **initState()** : Appelé une seule fois, après la création. Idéal pour initialiser des données
3. **didChangeDependencies()** : Appelé après initState et quand les dépendances changent
4. **build()** : Construit le widget tree. Appelé à chaque rebuild
5. **setState()** : Déclenche un rebuild
6. **didUpdateWidget()** : Appelé quand le widget parent change
7. **deactivate()** : Appelé quand le widget est retiré du tree
8. **dispose()** : Appelé avant la destruction. Idéal pour nettoyer (controllers, listeners)

**Exemple :**
```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    super.initState();
    // Initialisation
  }
  
  @override
  void dispose() {
    // Nettoyage
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

---

### 3. Qu'est-ce que le BuildContext et à quoi sert-il ?

**Réponse :**
Le `BuildContext` est une référence à l'emplacement d'un widget dans l'arbre des widgets.

**Utilisations principales :**
1. **Navigation** : `Navigator.of(context).push()`
2. **Thème** : `Theme.of(context).primaryColor`
3. **MediaQuery** : `MediaQuery.of(context).size`
4. **Provider** : `Provider.of<MyProvider>(context)`
5. **Localisation** : `Localizations.of(context)`

**Points importants :**
- Ne pas stocker le BuildContext dans une variable si le widget peut être reconstruit
- Toujours vérifier `mounted` avant d'utiliser le context dans des callbacks asynchrones
- Le context est disponible uniquement dans la méthode `build()` et les callbacks synchrones

**Exemple :**
```dart
@override
Widget build(BuildContext context) {
  final theme = Theme.of(context);
  final size = MediaQuery.of(context).size;
  
  return Container(
    color: theme.primaryColor,
    width: size.width,
  );
}
```

---

### 4. Quelle est la différence entre const et final en Dart ?

**Réponse :**

**final** :
- Variable qui ne peut être assignée qu'une seule fois
- Peut être calculée au runtime
- Instance peut être différente à chaque exécution

```dart
final name = 'John';
final timestamp = DateTime.now(); // OK - calculé au runtime
```

**const** :
- Variable constante à la compilation
- Valeur connue au moment de la compilation
- Instance partagée (même objet en mémoire)

```dart
const pi = 3.14;
const name = 'John';
const timestamp = DateTime.now(); // ❌ ERREUR - pas connu à la compilation
```

**Const constructors :**
```dart
const SizedBox(height: 16) // Même instance réutilisée
SizedBox(height: 16) // Nouvelle instance à chaque fois
```

**Avantage de const :**
- Performance : évite de créer de nouveaux objets
- Optimisation : Flutter peut optimiser les widgets const

---

### 5. Expliquez async/await vs Future.then()

**Réponse :**

**Future.then()** (Style callback) :
```dart
fetchData().then((data) {
  print(data);
  return processData(data);
}).then((processed) {
  print(processed);
}).catchError((error) {
  print('Error: $error');
});
```

**async/await** (Style moderne) :
```dart
Future<void> loadData() async {
  try {
    final data = await fetchData();
    print(data);
    final processed = await processData(data);
    print(processed);
  } catch (error) {
    print('Error: $error');
  }
}
```

**Avantages de async/await :**
- Code plus lisible et linéaire
- Gestion d'erreurs plus simple avec try/catch
- Plus facile à déboguer
- Évite le "callback hell"

**Quand utiliser chacun ?**
- async/await : Pour la plupart des cas (recommandé)
- Future.then() : Pour des transformations simples ou chaînes de futures

---

### 6. Qu'est-ce qu'un Stream et comment l'utiliser ?

**Réponse :**
Un `Stream` est une séquence asynchrone d'événements.

**Création d'un Stream :**
```dart
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}
```

**Écouter un Stream :**
```dart
// Méthode 1 : listen()
countStream().listen(
  (value) => print(value),
  onError: (error) => print('Error: $error'),
  onDone: () => print('Done'),
);

// Méthode 2 : await for
Future<void> listenToStream() async {
  await for (final value in countStream()) {
    print(value);
  }
}
```

**StreamBuilder dans Flutter :**
```dart
StreamBuilder<int>(
  stream: countStream(),
  builder: (context, snapshot) {
    if (snapshot.hasError) return Text('Error');
    if (!snapshot.hasData) return CircularProgressIndicator();
    return Text('Count: ${snapshot.data}');
  },
)
```

**Cas d'usage :**
- Écouter les changements d'authentification
- Mises à jour en temps réel (chat, notifications)
- Événements utilisateur (clics, scroll)

---

## 🔄 Gestion d'État (90% des entretiens)

### 7. Comparez Provider, Bloc, Riverpod et GetX

**Réponse :**

**Provider** (Simple, recommandé par Google) :
- ✅ Simple à comprendre
- ✅ Intégré avec Flutter
- ✅ Bon pour petits/moyens projets
- ❌ Peut devenir verbeux pour des états complexes

```dart
Provider.of<MyProvider>(context)
Consumer<MyProvider>(builder: (context, provider, child) => ...)
```

**Bloc** (Pattern BLoC) :
- ✅ Séparation claire Event/State
- ✅ Testable
- ✅ Bon pour projets complexes
- ❌ Plus de boilerplate

```dart
BlocProvider(
  create: (context) => CounterBloc(),
  child: BlocBuilder<CounterBloc, CounterState>(
    builder: (context, state) => Text('${state.count}'),
  ),
)
```

**Riverpod** (Successeur de Provider) :
- ✅ Type-safe à la compilation
- ✅ Pas besoin de BuildContext
- ✅ Meilleure gestion des dépendances
- ❌ Courbe d'apprentissage

```dart
final counterProvider = StateNotifierProvider((ref) => CounterNotifier());
ref.watch(counterProvider)
```

**GetX** (Tout-en-un) :
- ✅ Très simple
- ✅ Navigation, état, dépendances
- ❌ Moins de contrôle
- ❌ Moins de "Flutter way"

**Recommandation :**
- Débutant : Provider
- Projet moyen : Provider ou Riverpod
- Projet complexe : Bloc ou Riverpod

---

### 8. Quand utiliser setState() vs Provider ?

**Réponse :**

**setState()** : État local à un widget
```dart
class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _count = 0; // État local
  
  void _increment() {
    setState(() {
      _count++; // Rebuild uniquement ce widget
    });
  }
}
```

**Provider** : État partagé entre plusieurs widgets
```dart
class CounterProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  
  void increment() {
    _count++;
    notifyListeners(); // Tous les widgets qui écoutent se rebuildent
  }
}
```

**Règle générale :**
- **setState()** : État utilisé uniquement dans ce widget (ex: animation locale, formulaire)
- **Provider** : État partagé entre plusieurs écrans (ex: authentification, panier)

---

### 9. Qu'est-ce que notifyListeners() et comment ça fonctionne ?

**Réponse :**
`notifyListeners()` est une méthode de `ChangeNotifier` qui informe tous les listeners qu'un changement a eu lieu.

**Fonctionnement :**
```dart
class MyProvider extends ChangeNotifier {
  int _value = 0;
  
  void increment() {
    _value++;
    notifyListeners(); // Déclenche la reconstruction des widgets qui écoutent
  }
}

// Dans un widget
Consumer<MyProvider>(
  builder: (context, provider, child) {
    return Text('${provider._value}'); // Rebuild automatique
  },
)
```

**Points importants :**
- Appeler `notifyListeners()` après chaque modification
- Ne pas appeler dans `build()` (boucle infinie)
- Utiliser `listen: false` si on n'a pas besoin d'écouter : `Provider.of<MyProvider>(context, listen: false)`

---

## 🎨 UI et Widgets (85% des entretiens)

### 10. Quelle est la différence entre ListView, ListView.builder et ListView.separated ?

**Réponse :**

**ListView** : Crée tous les enfants immédiatement
```dart
ListView(
  children: [
    ListTile(title: Text('Item 1')),
    ListTile(title: Text('Item 2')),
    // Tous créés en même temps
  ],
)
```
- ❌ Performance : Crée tous les widgets même s'ils ne sont pas visibles
- ✅ Simple pour petites listes (< 10 items)

**ListView.builder** : Lazy loading (création à la demande)
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
)
```
- ✅ Performance : Crée uniquement les widgets visibles
- ✅ Utilisé pour grandes listes (100+ items)

**ListView.separated** : Comme builder + séparateurs
```dart
ListView.separated(
  itemCount: items.length,
  separatorBuilder: (context, index) => Divider(),
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
)
```
- ✅ Séparateurs automatiques entre les items

**Recommandation :** Toujours utiliser `ListView.builder` pour les listes dynamiques.

---

### 11. Expliquez la différence entre Container, SizedBox et Padding

**Réponse :**

**Container** : Widget polyvalent (décorations, contraintes, padding, margin)
```dart
Container(
  width: 100,
  height: 100,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius: BorderRadius.circular(8),
  ),
  child: Text('Hello'),
)
```

**SizedBox** : Uniquement pour les dimensions
```dart
SizedBox(
  width: 100,
  height: 100,
  child: Text('Hello'),
)
```
- ✅ Plus performant que Container si on n'a besoin que de dimensions
- ✅ Utilisé souvent pour l'espacement : `SizedBox(height: 16)`

**Padding** : Uniquement pour le padding
```dart
Padding(
  padding: EdgeInsets.all(16),
  child: Text('Hello'),
)
```
- ✅ Plus sémantique si on n'a besoin que de padding
- ✅ Plus performant que Container avec juste du padding

**Règle :** Utiliser le widget le plus spécifique possible.

---

### 12. Qu'est-ce que le widget tree et comment Flutter optimise-t-il le rendu ?

**Réponse :**

**Widget Tree** : Structure hiérarchique des widgets
```dart
MaterialApp
  └── Scaffold
      ├── AppBar
      └── Column
          ├── Text
          └── ElevatedButton
```

**Optimisations de Flutter :**

1. **Const Constructors** : Réutilise les instances
   ```dart
   const Text('Hello') // Même instance réutilisée
   ```

2. **RepaintBoundary** : Limite les repaints
   ```dart
   RepaintBoundary(
     child: ExpensiveWidget(),
   )
   ```

3. **Keys** : Aide Flutter à identifier les widgets
   ```dart
   ListView.builder(
     key: ValueKey(item.id),
     itemBuilder: (context, index) => ItemWidget(item),
   )
   ```

4. **Lazy Loading** : ListView.builder ne crée que les widgets visibles

5. **Diff Algorithm** : Compare l'ancien et le nouveau widget tree, ne rebuild que ce qui change

---

## 🚀 Performance (80% des entretiens)

### 13. Comment identifier et corriger le "jank" (lag) dans Flutter ?

**Réponse :**

**Identifier le jank :**
1. Activer les performance overlays : `flutter run --profile`
2. Utiliser Flutter DevTools
3. Surveiller les frames qui prennent > 16ms (60 FPS)

**Causes communes :**

1. **Builds inutiles**
   ```dart
   // ❌ Mauvais : Rebuild tout le widget
   setState(() {
     _counter++;
   });
   
   // ✅ Bon : Utiliser const
   const Text('Static text')
   ```

2. **Calculs lourds dans build()**
   ```dart
   // ❌ Mauvais
   Widget build(BuildContext context) {
     final expensive = heavyCalculation(); // Recalculé à chaque build
     return Text('$expensive');
   }
   
   // ✅ Bon : Calculer une seule fois
   late final _expensive = heavyCalculation();
   ```

3. **Images non optimisées**
   ```dart
   // ✅ Utiliser cached_network_image
   CachedNetworkImage(imageUrl: url)
   ```

4. **Pas de lazy loading**
   ```dart
   // ❌ Mauvais : Crée tous les widgets
   Column(children: items.map((e) => ItemWidget(e)).toList())
   
   // ✅ Bon : Lazy loading
   ListView.builder(itemBuilder: (context, i) => ItemWidget(items[i]))
   ```

**Solutions :**
- Utiliser `const` constructors
- Éviter les calculs dans `build()`
- Utiliser `ListView.builder` pour les listes
- Optimiser les images
- Utiliser `RepaintBoundary` pour les widgets coûteux

---

### 14. Qu'est-ce que le "rebuild" et comment l'éviter ?

**Réponse :**

**Rebuild** : Reconstruction d'un widget quand `setState()` ou `notifyListeners()` est appelé.

**Problème :**
```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MyProvider>(context); // Rebuild à chaque changement
    return Column(
      children: [
        Text('Static'), // Rebuild inutile
        Text('${provider.value}'), // Rebuild nécessaire
      ],
    );
  }
}
```

**Solutions :**

1. **Consumer avec child**
   ```dart
   Consumer<MyProvider>(
     builder: (context, provider, child) {
       return Column(
         children: [
           child!, // Ne rebuild pas
           Text('${provider.value}'),
         ],
       );
     },
     child: Text('Static'), // Construit une seule fois
   )
   ```

2. **Selector (Provider)**
   ```dart
   Selector<MyProvider, int>(
     selector: (_, provider) => provider.value,
     builder: (context, value, child) {
       return Text('$value'); // Rebuild uniquement si value change
     },
   )
   ```

3. **listen: false**
   ```dart
   final provider = Provider.of<MyProvider>(context, listen: false);
   // Ne rebuild pas, juste accès à l'instance
   ```

---

## 🔐 Navigation (75% des entretiens)

### 15. Quelle est la différence entre Navigator.push() et Navigator.pushNamed() ?

**Réponse :**

**Navigator.push()** : Navigation directe avec une route
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(),
  ),
);
```
- ✅ Type-safe
- ❌ Pas de gestion centralisée des routes

**Navigator.pushNamed()** : Navigation avec nom de route
```dart
// Définir les routes
MaterialApp(
  routes: {
    '/second': (context) => SecondScreen(),
  },
);

// Naviguer
Navigator.pushNamed(context, '/second');
```
- ✅ Routes centralisées
- ✅ Plus facile à maintenir
- ❌ Moins type-safe

**go_router (Moderne)** :
```dart
context.push('/second'); // Type-safe + routes centralisées
```

---

### 16. Comment passer des données entre les écrans ?

**Réponse :**

**Méthode 1 : Constructeur**
```dart
// Navigation
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(data: myData),
  ),
);

// Réception
class SecondScreen extends StatelessWidget {
  final String data;
  const SecondScreen({required this.data});
}
```

**Méthode 2 : Arguments nommés**
```dart
// Navigation
Navigator.pushNamed(
  context,
  '/second',
  arguments: {'key': 'value'},
);

// Réception
final args = ModalRoute.of(context)!.settings.arguments as Map;
```

**Méthode 3 : Provider (État partagé)**
```dart
// Définir dans Provider
class MyProvider extends ChangeNotifier {
  String _data = '';
  String get data => _data;
}

// Accéder depuis n'importe quel écran
final data = Provider.of<MyProvider>(context).data;
```

**Méthode 4 : Callback**
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => SecondScreen(
      onDataReturned: (data) {
        // Traiter les données retournées
      },
    ),
  ),
).then((result) {
  // Résultat retourné
});
```

---

## 🧪 Tests (70% des entretiens)

### 17. Comment tester un widget Flutter ?

**Réponse :**

**Test widget basique :**
```dart
testWidgets('Counter increments', (WidgetTester tester) async {
  // Arrange
  await tester.pumpWidget(MyApp());
  
  // Act
  await tester.tap(find.byIcon(Icons.add));
  await tester.pump(); // Déclenche le rebuild
  
  // Assert
  expect(find.text('1'), findsOneWidget);
});
```

**Trouver des widgets :**
```dart
find.text('Hello')
find.byType(Button)
find.byKey(Key('my-key'))
find.byIcon(Icons.add)
```

**Interactions :**
```dart
await tester.tap(find.byType(Button));
await tester.enterText(find.byType(TextField), 'text');
await tester.drag(find.byType(ListView), Offset(0, -100));
```

**Tester avec Provider :**
```dart
testWidgets('Test with Provider', (tester) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => MyProvider(),
      child: MyApp(),
    ),
  );
  
  // Test...
});
```

---

## 📦 Packages et Dépendances (65% des entretiens)

### 18. Comment choisir un package Flutter ?

**Réponse :**

**Critères d'évaluation :**

1. **Popularité** : Nombre de likes, utilisateurs
2. **Maintenance** : Dernière mise à jour récente
3. **Documentation** : README clair, exemples
4. **Compatibilité** : Version Flutter supportée
5. **Issues** : Nombre et type de problèmes ouverts
6. **Licence** : Compatible avec votre projet

**Vérifications :**
```bash
# Vérifier les dépendances
flutter pub deps

# Vérifier les mises à jour
flutter pub outdated

# Analyser le code
flutter analyze
```

**Alternatives natives :**
- Préférer les solutions natives Flutter si possible
- Éviter les packages non maintenus

---

### 19. Expliquez le versioning sémantique dans pubspec.yaml

**Réponse :**

**Format :** `major.minor.patch`

**Exemples :**
```yaml
dependencies:
  package: ^1.2.3  # >=1.2.3 <2.0.0
  package: 1.2.3   # Exactement 1.2.3
  package: >=1.2.3 # >=1.2.3
  package: <2.0.0  # <2.0.0
```

**Signification :**
- **^1.2.3** : Accepte 1.2.3 à 1.x.x (pas 2.0.0)
- **~1.2.3** : Accepte 1.2.3 à 1.2.x (pas 1.3.0)
- **1.2.3** : Version exacte

**Recommandation :**
- Utiliser `^` pour la plupart des cas
- Utiliser version exacte pour les packages critiques

---

## 🎯 Questions Avancées (50% des entretiens)

### 20. Qu'est-ce que le "tree shaking" et comment ça fonctionne ?

**Réponse :**

**Tree shaking** : Processus qui supprime le code non utilisé lors de la compilation.

**Fonctionnement :**
1. Flutter analyse le code utilisé
2. Supprime les fonctions/classes non référencées
3. Réduit la taille de l'app

**Exemple :**
```dart
// Si on n'utilise que Text, les autres widgets sont supprimés
import 'package:flutter/material.dart';

void main() {
  runApp(Text('Hello')); // Seul Text est inclus dans le build
}
```

**Optimisation :**
- Utiliser des imports spécifiques : `import 'package:flutter/material.dart' show Text;`
- Éviter les imports globaux inutiles

---

### 21. Expliquez la différence entre debug, profile et release mode

**Réponse :**

**Debug Mode** (`flutter run`) :
- Hot reload activé
- Assertions activées
- Performance non optimisée
- Symboles de debug inclus
- Taille d'app plus grande

**Profile Mode** (`flutter run --profile`) :
- Performance optimisée
- Hot reload désactivé
- Utilisé pour mesurer les performances
- Taille d'app moyenne

**Release Mode** (`flutter run --release` ou `flutter build`) :
- Performance maximale
- Code optimisé (tree shaking)
- Taille d'app minimale
- Pas de hot reload
- Utilisé pour la production

**Commandes :**
```bash
flutter run                    # Debug
flutter run --profile          # Profile
flutter run --release          # Release
flutter build apk --release    # Build release APK
```

---

## 💡 Questions de Problème-Résolution (60% des entretiens)

### 22. Comment déboguer une app Flutter qui crash au démarrage ?

**Réponse :**

**Étapes de débogage :**

1. **Vérifier les logs**
   ```bash
   flutter run --verbose
   ```

2. **Vérifier les erreurs de compilation**
   ```bash
   flutter analyze
   flutter pub get
   ```

3. **Vérifier main.dart**
   - Erreurs dans `main()`
   - Problèmes d'initialisation asynchrone

4. **Vérifier les dépendances**
   ```bash
   flutter pub deps
   flutter clean
   flutter pub get
   ```

5. **Vérifier la configuration**
   - `AndroidManifest.xml`
   - `Info.plist` (iOS)
   - `pubspec.yaml`

6. **Utiliser Flutter DevTools**
   - Inspecter les erreurs
   - Vérifier les performances

---

### 23. Comment gérer les erreurs réseau dans Flutter ?

**Réponse :**

**Gestion basique :**
```dart
try {
  final response = await http.get(url);
  if (response.statusCode == 200) {
    // Succès
  } else {
    // Erreur HTTP
  }
} on SocketException {
  // Pas de connexion Internet
} on TimeoutException {
  // Timeout
} on HttpException {
  // Erreur HTTP
} catch (e) {
  // Autre erreur
}
```

**Avec retry :**
```dart
Future<T> fetchWithRetry<T>(
  Future<T> Function() fetch, {
  int maxRetries = 3,
}) async {
  for (int i = 0; i < maxRetries; i++) {
    try {
      return await fetch();
    } catch (e) {
      if (i == maxRetries - 1) rethrow;
      await Future.delayed(Duration(seconds: 2 * (i + 1)));
    }
  }
  throw Exception('Max retries reached');
}
```

**Avec package (dio) :**
```dart
final dio = Dio();
dio.interceptors.add(
  RetryInterceptor(
    retries: 3,
    retryDelays: [
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 3),
    ],
  ),
);
```

---

## 🎓 Questions Conceptuelles (40% des entretiens)

### 24. Qu'est-ce que le "Flutter way" ?

**Réponse :**

Le "Flutter way" fait référence aux meilleures pratiques et conventions Flutter :

1. **Composition over inheritance** : Préférer composer des widgets plutôt qu'hériter
2. **Widgets immutables** : Les widgets sont immuables, on crée de nouvelles instances
3. **Declarative UI** : UI déclarative (décrire l'état souhaité) vs impérative
4. **Everything is a widget** : Tout est un widget en Flutter
5. **Hot reload** : Utiliser le hot reload pour itérer rapidement
6. **Material Design / Cupertino** : Suivre les guidelines de design

**Exemple :**
```dart
// ✅ Flutter way : Composition
Column(
  children: [
    Text('Title'),
    Text('Subtitle'),
  ],
)

// ❌ Pas Flutter way : Créer un widget custom pour tout
CustomTitleSubtitleWidget()
```

---

### 25. Pourquoi Flutter compile en code natif ?

**Réponse :**

**AOT (Ahead of Time) Compilation :**
- Flutter compile le code Dart en code machine natif
- Pas d'interpréteur au runtime
- Performance native

**Avantages :**
- Performance maximale (60 FPS)
- Pas de "JavaScript bridge" comme React Native
- Taille d'app optimisée

**Processus :**
1. Code Dart → Compilé en code machine
2. Widgets → Rendu directement par le moteur Flutter (Skia)
3. Pas de conversion au runtime

**Comparaison :**
- **React Native** : JavaScript → Bridge → Native
- **Flutter** : Dart → Code natif direct

---

## 📝 Résumé des Points Clés

### Questions à Maîtriser Absolument :
1. ✅ StatelessWidget vs StatefulWidget
2. ✅ Cycle de vie d'un StatefulWidget
3. ✅ BuildContext
4. ✅ async/await
5. ✅ ListView.builder
6. ✅ Provider vs setState
7. ✅ Navigation

### Questions Fréquentes Moyennes :
8. ✅ Stream et StreamBuilder
9. ✅ Performance et jank
10. ✅ Tests de widgets
11. ✅ Gestion d'erreurs
12. ✅ const vs final

### Questions Avancées :
13. ✅ Architecture (BLoC, Provider, etc.)
14. ✅ Tree shaking
15. ✅ Debug vs Release mode

---

## 🎯 Conseils pour l'Entretien

1. **Préparez des exemples concrets** de votre projet
2. **Montrez que vous comprenez** le "pourquoi" pas juste le "comment"
3. **Soyez honnête** si vous ne savez pas, mais montrez votre capacité à apprendre
4. **Posez des questions** sur leur stack technique
5. **Montrez votre passion** pour Flutter et le développement mobile

**Bonne chance ! 🚀**

