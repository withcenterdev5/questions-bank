# Provider Pattern Cheatsheet
### Based on your PostProvider + PostService + PostRepository app

---

## The Big Picture — How All Layers Connect

```
UI (HomeScreen)
  │  context.watch<PostProvider>()   ← listens for changes
  │  context.read<PostProvider>()    ← calls methods
  ↓
PostProvider                         ← manages state (loading / error / data)
  │  _repository.getPosts()
  ↓
PostRepository                       ← middle man, passes calls through
  │  _service.getPosts()
  ↓
PostService                          ← simulates/calls the actual API
```

Each layer has ONE job:
- **Service** — talks to the outside world (API, database)
- **Repository** — sits between service and provider (future caching goes here)
- **Provider** — manages state and notifies the UI when something changes
- **UI** — reads from provider and renders accordingly

---

## 1. The Service — `post.service.dart`

Simulates an API call using `Future.delayed`. In a real app this is where you'd call `http.get(...)`.

```dart
import 'package:code_without_ai/models/post/post.model.dart';

class PostService {
  PostService();

  /// Simulates fetching a single post from an API.
  Future<Post> getPost() async {
    return await Future.delayed(const Duration(seconds: 3), () {
      return Post(
        title: 'My Post',
        content: 'Lorem ipsum...',
        author: 'Ronnie Cutamora',
        date: DateTime(2026, 2, 23),
      );
    });
  }

  /// Simulates fetching a list of posts from an API.
  Future<List<Post>> getPosts() async {
    return await Future.delayed(const Duration(seconds: 3), () {
      return [
        Post(title: 'First Post',  content: '...', author: 'Ronnie',   date: DateTime(2026, 1, 1)),
        Post(title: 'Second Post', content: '...', author: 'Cutamora', date: DateTime(2026, 1, 15)),
      ];
    });
  }
}
```

**Key syntax:**
```dart
Future<Post>        // returns a single Post eventually
Future<List<Post>>  // returns a list of Posts eventually
async               // marks a function as asynchronous
await               // waits for the Future to complete before continuing
Future.delayed(Duration(seconds: 3), () => value)  // fake network delay
```

---

## 2. The Repository — `post.repository.dart`

Passes calls from the provider down to the service. In a real app this is where you'd add caching — "if I already have the data, don't call the service again."

```dart
import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/services/post/post.service.dart';

class PostRepository {
  final PostService _service;       // injected via constructor
  PostRepository(this._service);    // shorthand constructor assignment

  /// Delegates single post fetching to [PostService].
  Future<Post> getPost() async {
    return await _service.getPost();
  }

  /// Delegates list fetching to [PostService].
  Future<List<Post>> getPosts() async {
    return await _service.getPosts();
  }
}
```

**Key syntax:**
```dart
final PostService _service;    // private field (underscore = private in Dart)
PostRepository(this._service); // constructor that assigns the field directly
```

---

## 3. The Provider — `post.provider.dart`

The most important file. It manages 3 pieces of state for each data shape, and tells the UI when to rebuild.

```dart
import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:flutter/material.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository _repository;

  // --- Single post state ---
  Post? _post;              // null until loaded
  bool _isLoading = false;
  String? _error;           // null if no error

  // --- Posts list state ---
  List<Post> _posts = [];   // empty until loaded
  bool _isLoadingPosts = false;
  String? _postsError;

  // Constructor — fetches immediately when provider is created
  PostProvider(this._repository) {
    fetchPost();
    fetchPosts();
  }

  // --- Getters (UI reads these) ---
  Post?       get post           => _post;
  bool        get isLoading      => _isLoading;
  String?     get error          => _error;
  List<Post>  get posts          => _posts;
  bool        get isLoadingPosts => _isLoadingPosts;
  String?     get postsError     => _postsError;

  // --- Methods ---
  Future<void> fetchPost() async {
    _isLoading = true;
    _error = null;
    notifyListeners();      // ← tells UI: "start showing spinner"

    try {
      _post = await _repository.getPost();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();    // ← tells UI: "stop spinner, show result or error"
    }
  }

  Future<void> fetchPosts() async {
    _isLoadingPosts = true;
    _postsError = null;
    notifyListeners();

    try {
      _posts = await _repository.getPosts();
    } catch (e) {
      _postsError = e.toString();
    } finally {
      _isLoadingPosts = false;
      notifyListeners();
    }
  }
}
```

---

## 4. The `fetchPosts()` Flow — Step by Step

Every fetch method always follows this exact same pattern:

```dart
Future<void> fetchPosts() async {
  // STEP 1 — enter loading state
  _isLoadingPosts = true;
  _postsError = null;        // clear any previous error
  notifyListeners();         // UI rebuilds → shows spinner

  try {
    // STEP 2 — do the async work
    _posts = await _repository.getPosts();

  } catch (e) {
    // STEP 3 — if anything throws, catch it
    _postsError = e.toString();

  } finally {
    // STEP 4 — ALWAYS runs, success or fail
    _isLoadingPosts = false;
    notifyListeners();       // UI rebuilds → shows list or error
  }
}
```

**Why `finally`?** If you put `_isLoadingPosts = false` inside `try`, it won't run if an error is thrown. `finally` always runs no matter what — so the spinner always stops.

---

## 5. Registering the Provider — `main.dart`

The provider must be registered above `MaterialApp.router` so every screen can access it.

```dart
import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:code_without_ai/router.dart';
import 'package:code_without_ai/services/post/post.service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PostProvider(
        PostRepository(PostService()),   // wire the full chain here
      ),
      child: MaterialApp.router(
        routerConfig: router,
        title: 'Mastering the basics',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 255, 228, 106),
          ),
        ),
      ),
    );
  }
}
```

**What `create: (_)` means:**
```dart
create: (_) => PostProvider(...)
//       ↑
//   BuildContext is passed in but you don't need it here, so you discard it with _
```

**The wiring chain inside `create`:**
```dart
PostProvider(          // provider needs a repository
  PostRepository(      // repository needs a service
    PostService()      // service needs nothing
  )
)
```

---

## 6. Consuming the Provider — `home.screen.dart`

```dart
import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostProvider>();
    //               ↑
    //   rebuilds this widget every time notifyListeners() is called

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, PostProvider provider) {
    // State 1 — Loading
    if (provider.isLoadingPosts) {
      return const Center(child: CircularProgressIndicator());
    }

    // State 2 — Error
    if (provider.postsError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Something went wrong',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(provider.postsError!,
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.read<PostProvider>().fetchPosts(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // State 3 — Success
    return RefreshIndicator(
      onRefresh: () => context.read<PostProvider>().fetchPosts(),
      child: ListView.builder(
        itemCount: provider.posts.length,
        itemBuilder: (context, index) {
          final post = provider.posts[index];
          return Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.title,
                      style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 4),
                  Text(post.content,
                      style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(post.author,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        '${post.date.year}-${post.date.month}-${post.date.day}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
```

---

## 7. `context.watch` vs `context.read`

This is the most important rule when using provider in the UI.

| | `context.watch<T>()` | `context.read<T>()` |
|---|---|---|
| **Use inside** | `build()` | callbacks (`onPressed`, `onRefresh`) |
| **What it does** | Subscribes — rebuilds when provider changes | Just reads — does NOT subscribe |
| **Why** | You want the UI to react to state changes | You just want to call a method, not listen |

```dart
// ✅ CORRECT — watching in build()
final provider = context.watch<PostProvider>();

// ✅ CORRECT — reading in a callback
onPressed: () => context.read<PostProvider>().fetchPosts()

// ❌ WRONG — never watch inside a callback
onPressed: () => context.watch<PostProvider>().fetchPosts()

// ❌ WRONG — never read inside build() if you need reactivity
final provider = context.read<PostProvider>();
```

---

## 8. The 3 UI States — Always Handle All Three

Every screen that fetches data must handle all 3 states or it will crash/look broken.

```
isLoadingPosts == true    →  CircularProgressIndicator()
postsError != null        →  error message + Retry button
posts is not empty        →  ListView.builder (the happy path)
```

```dart
if (provider.isLoadingPosts) {
  return const Center(child: CircularProgressIndicator());
}

if (provider.postsError != null) {
  return Center(child: Text(provider.postsError!));
}

// happy path — safe to use provider.posts here
return ListView.builder(...);
```

---

## 9. `notifyListeners()` — The Heartbeat

`notifyListeners()` is what connects the provider to the UI. Every time you call it, every widget that is `watch`ing this provider rebuilds.

```
fetchPosts() called
  │
  ├── _isLoadingPosts = true
  ├── notifyListeners()     ← UI rebuilds → sees isLoadingPosts=true → shows spinner
  │
  │   ... 3 seconds pass ...
  │
  ├── _posts = [Post, Post, Post]
  ├── _isLoadingPosts = false
  └── notifyListeners()     ← UI rebuilds → sees posts=[...] → shows ListView
```

**Rule:** Any time you change a private field that the UI depends on, you MUST call `notifyListeners()` afterwards or the UI will never know.

---

## 10. Folder Structure

```
lib/
├── main.dart                              Registers ChangeNotifierProvider
├── models/
│   └── post/
│       └── post.model.dart               Shape of one Post
├── services/
│   └── post/
│       └── post.service.dart             Talks to the API (Future.delayed for now)
├── repositories/
│   └── post/
│       └── post.repository.dart          Passes calls from provider to service
├── providers/
│   └── post/
│       └── post.provider.dart            Manages state, calls notifyListeners()
└── screens/
    └── home/
        └── home.screen.dart              Watches provider, renders 3 states
```

---

## Checklist: Adding a New Provider from Scratch

- [ ] Create the model (`post.model.dart`)
- [ ] Create the service with `Future<T>` return types (`post.service.dart`)
- [ ] Create the repository that takes the service in its constructor (`post.repository.dart`)
- [ ] Create the provider that `extends ChangeNotifier` (`post.provider.dart`)
- [ ] Add private fields: the data, `_isLoading`, `_error`
- [ ] Add public getters for all private fields
- [ ] Write `fetchX()` with the try / catch / finally pattern
- [ ] Call `notifyListeners()` at the start AND end of every fetch
- [ ] Call `fetchX()` in the constructor so data loads immediately
- [ ] Register with `ChangeNotifierProvider` in `main.dart`, wiring the chain
- [ ] In the screen, use `context.watch<YourProvider>()` inside `build()`
- [ ] Handle all 3 states: loading → error → success
- [ ] Use `context.read<YourProvider>()` inside callbacks like `onPressed`