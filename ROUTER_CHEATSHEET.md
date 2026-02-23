# go_router Cheatsheet
### Bottom Nav + Nested Routes + Passing Data

---

## The Big Picture — How All Files Connect

```
main.dart
  └── MaterialApp.router(routerConfig: router)
        └── router.dart  ← the brain of navigation
              └── StatefulShellRoute
                    └── ScaffoldWithNavigation  ← persistent shell (tabs + body)
                          ├── Branch 1 → HomeScreen         /
                          ├── Branch 2 → AboutScreen        /about
                          └── Branch 3 → SettingsScreen     /settings
                                             └── ProfileScreen   /settings/profile
```

---

## 1. Entry Point — `main.dart`

Use `MaterialApp.router` (NOT `MaterialApp`) and pass your router in.

```dart
import 'package:code_without_ai/router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,           // <-- hand off routing to go_router
      title: 'Mastering the basics',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 207, 2, 104),
        ),
      ),
    );
  }
}
```


---

## 2. The Model — `destination.model.dart`

A simple data class to represent each tab. Keeps your tab data in one place so the router and the nav bar always stay in sync.

```dart
import 'package:flutter/material.dart';

class Destination {
  const Destination({required this.label, required this.icon});
  final String label;
  final IconData icon;
}
```

---

## 3. The Router — `router.dart`

This is the most important file. It defines the entire navigation tree.

```dart
import 'package:code_without_ai/models/destination.model.dart';
import 'package:code_without_ai/models/user/user.model.dart';
import 'package:code_without_ai/screens/about/about.screen.dart';
import 'package:code_without_ai/screens/home/home.screen.dart';
import 'package:code_without_ai/screens/settings/profile/profile.screen.dart';
import 'package:code_without_ai/screens/settings/settings.screen.dart';
import 'package:code_without_ai/widgets/scaffold_with_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// A single global navigator key for the root
final _navigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

// Tab data — one entry per branch, in the same order
const destinations = [
  Destination(label: 'Home',     icon: Icons.home),
  Destination(label: 'Explore',  icon: Icons.explore),
  Destination(label: 'Settings', icon: Icons.settings),
];

final router = GoRouter(
  debugLogDiagnostics: true,   // prints route changes to console — great for debugging
  initialLocation: '/',
  navigatorKey: _navigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavigation(navigationShell: navigationShell);
      },
      branches: [

        // Branch 1 — Home tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => HomeScreen(),
            ),
          ],
        ),

        // Branch 2 — Explore/About tab
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/about',
              builder: (context, state) => AboutScreen(),
            ),
          ],
        ),

        // Branch 3 — Settings tab (with a nested child route)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => SettingsScreen(),
              routes: [                   // <-- nested routes go here
                GoRoute(
                  path: 'profile',       // ⚠️ NO leading slash on child routes!
                  builder: (context, state) => ProfileScreen(
                    user: state.extra as User,   // <-- receive passed data
                  ),
                ),
              ],
            ),
          ],
        ),

      ],
    ),
  ],
);
```

### Rules to memorize
| Rule | Example |
|------|---------|
| Root branch paths need a leading `/` | `path: '/settings'` |
| Child (nested) paths have NO leading `/` | `path: 'profile'` |
| Full URL of a child = parent path + `/` + child path | `/settings/profile` |
| Each branch needs a **unique** root path | `/`, `/about`, `/settings` |
| `destinations` list order must match `branches` order | index 0 = branch 0 |

---

## 4. The Shell Widget — `scaffold_with_navigation.dart`

The persistent wrapper that stays on screen the whole time. It renders the active tab in `body` and the nav bar at the bottom.

```dart
import 'package:code_without_ai/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavigation extends StatelessWidget {
  const ScaffoldWithNavigation({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,   // renders whichever branch is active
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,       // which tab is active
        onDestinationSelected: navigationShell.goBranch,  // switch tabs
        indicatorColor: Theme.of(context).primaryColor,
        destinations: destinations.map((destination) =>
          NavigationDestination(
            icon: Icon(destination.icon),
            label: destination.label,
            selectedIcon: Icon(destination.icon, color: Colors.white),
          ),
        ).toList(),
      ),
    );
  }
}
```

### The two key properties of `navigationShell`
| Property | What it does |
|----------|-------------|
| `navigationShell.currentIndex` | Tells the `NavigationBar` which tab to highlight |
| `navigationShell.goBranch(index)` | Switches to the tab at that index |

> ⚠️ **Never use `context.go()` to switch tabs** — it destroys the shell. Always use `navigationShell.goBranch`.

---

## 5. Passing Data with `extra` — `settings.screen.dart`

Use `context.push(path, extra: object)` to pass data to the next screen.

```dart
import 'package:code_without_ai/models/user/user.model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Create or retrieve the object you want to pass
    final user = User(
      name: 'Ronnie Cutamora',
      email: 'ronniecutamora47@gmail.com',
    );

    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Center(
        child: FilledButton(
          onPressed: () => context.push('/settings/profile', extra: user), // <-- pass it here
          child: Text("View Profile Screen"),
        ),
      ),
    );
  }
}
```

---

## 6. Receiving Data — `profile.screen.dart`

Receive data as a constructor argument. The router casts `state.extra` and passes it in.

```dart
import 'package:code_without_ai/models/user/user.model.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user});

  final User user;   // <-- typed field, not dynamic

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 80.0,
              child: Icon(Icons.person_outlined, size: 80),
            ),
            const SizedBox(height: 20),
            Text(user.name),
            const SizedBox(height: 10),
            Text(user.email),
          ],
        ),
      ),
    );
  }
}
```

---

## 7. The Data Model — `user.model.dart`

Any object you pass via `extra` must be a class. Plain types like `String` and `int` also work.

```dart
class User {
  String name;
  String email;
  User({required this.name, required this.email});
}
```

---

## Quick Reference — Navigation Methods

| Method | When to use |
|--------|-------------|
| `context.go('/path')` | Jump to a route, clears the stack |
| `context.push('/path')` | Push onto the stack (back button works) |
| `context.push('/path', extra: object)` | Push and pass data |
| `context.pop()` | Go back |
| `navigationShell.goBranch(index)` | Switch bottom nav tabs |

---

## The `extra` Pattern — End to End

```
SENDER (settings.screen.dart)
  final user = User(name: '...', email: '...');
  context.push('/settings/profile', extra: user);
          |
          | go_router stores `user` in GoRouterState.extra
          ↓
ROUTER (router.dart)
  GoRoute(
    path: 'profile',
    builder: (context, state) => ProfileScreen(
      user: state.extra as User,   // cast from Object? to User
    ),
  )
          |
          | router passes it as a constructor arg
          ↓
RECEIVER (profile.screen.dart)
  final User user;   // use it directly, fully typed
```

---

## File & Folder Structure

```
lib/
├── main.dart                          Entry point, MaterialApp.router
├── router.dart                        All routes defined here
├── models/
│   ├── destination.model.dart         Tab data (label + icon)
│   └── user/
│       └── user.model.dart            Passed via extra
├── screens/
│   ├── home/
│   │   └── home.screen.dart
│   ├── about/
│   │   └── about.screen.dart
│   └── settings/
│       ├── settings.screen.dart       Pushes to profile with extra
│       └── profile/
│           └── profile.screen.dart    Receives User via constructor
└── widgets/
    └── scaffold_with_navigation.dart  Shell with NavigationBar
```

---

## Most Common Mistakes

| Mistake | Fix |
|---------|-----|
| Child route path has a leading `/` like `path: '/profile'` | Remove it → `path: 'profile'` |
| Two branches share the same root path | Every branch needs a unique path |
| Using `context.go()` to switch tabs | Use `navigationShell.goBranch(index)` |
| Forgetting `ColorScheme` before `.fromSeed(...)` | `ColorScheme.fromSeed(...)` |
| `state.extra` is `null` at the receiver | Make sure you passed `extra:` at the sender |
| `destinations` list is out of order with `branches` | They must be in the same order — index matters |
| Using `MaterialApp` instead of `MaterialApp.router` | Must use `.router` when using go_router |

---

## Checklist: Building from Scratch

- [ ] Create `Destination` model
- [ ] Create `destinations` list (label + icon per tab)
- [ ] Create each screen widget
- [ ] Create `ScaffoldWithNavigation` using `navigationShell`
- [ ] Define `GoRouter` with `StatefulShellRoute.indexedStack`
- [ ] Add one `StatefulShellBranch` per tab with a unique root path
- [ ] Add nested `routes: []` inside a `GoRoute` for child screens
- [ ] Use `context.push('/parent/child', extra: object)` to navigate with data
- [ ] Cast `state.extra as YourType` in the router and pass to screen constructor
- [ ] Wire `MaterialApp.router(routerConfig: router)` in `main.dart`