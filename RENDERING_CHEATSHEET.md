# Rendering a List Cheatsheet
### Based on your HomeScreen + Post app

---

## The Big Picture — 3 Things You Always Need

```
1. A model class        → defines the shape of one item  (Post)
2. A list of data       → the actual items               (List<Post> posts)
3. ListView.builder     → renders the list on screen
```

---

## 1. The Model — `post.model.dart`

Defines what one post looks like. Every item in your list will be this type.

```dart
class Post {
  final String title;
  final String content;
  final String author;
  final DateTime date;

  const Post({
    required this.title,
    required this.content,
    required this.author,
    required this.date,
  });
}
```

**Rules to remember:**
- Use `final` — post data shouldn't change after creation
- Use `const Post(...)` in your list so Flutter can optimize it
- Every field that is required goes inside the constructor with `required`

---

## 2. The Fake Data — inside `home.screen.dart`

Until you have an API, hardcode a list directly in your screen. Declare it inside `build()`.

```dart
final List<Post> posts = [
  Post(
    title: 'First Post',
    content: 'This is the content of the first post.',
    author: 'Ronnie',
    date: DateTime(2025, 1, 1),
  ),
  Post(
    title: 'Second Post',
    content: 'This is the content of the second post.',
    author: 'Cutamora',
    date: DateTime(2025, 2, 14),
  ),
];
```

**`DateTime` syntax:**
```dart
DateTime(year, month, day)
DateTime(2025, 1, 1)     // January 1, 2025
DateTime.now()           // current date and time
```

---

## 3. `ListView.builder` — The Renderer

This is the widget you use to render any list. It only builds items the user can currently see, so it stays fast even with 1000 items.

```dart
ListView.builder(
  itemCount: posts.length,           // total number of items in the list
  itemBuilder: (context, index) {    // called once per visible item
    final post = posts[index];       // grab current item by index
    return Card( ... );              // return ONE widget per item
  },
)
```

### How it works step by step

```
posts = [Post A, Post B, Post C]
              ↓
itemCount: 3  → Flutter knows there are 3 items

itemBuilder called with index 0 → posts[0] → Post A → renders Card A
itemBuilder called with index 1 → posts[1] → Post B → renders Card B
itemBuilder called with index 2 → posts[2] → Post C → renders Card C
```

Flutter calls `itemBuilder` automatically for each visible item as the user scrolls. You never call it yourself.

> ⚠️ **Common mistake:** Returning nothing or a Container() from itemBuilder — every index MUST return a widget.

---

## 4. The Full `home.screen.dart`

```dart
import 'package:code_without_ai/models/post/post.model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Post> posts = [
      Post(
        title: 'First Post',
        content: 'This is the content of the first post.',
        author: 'Ronnie',
        date: DateTime(2025, 1, 1),
      ),
      Post(
        title: 'Second Post',
        content: 'This is the content of the second post.',
        author: 'Cutamora',
        date: DateTime(2025, 2, 14),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(post.content),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        post.author,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      Text(
                        '${post.date.year}-${post.date.month}-${post.date.day}',
                        style: const TextStyle(color: Colors.grey),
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

## 5. The Widget Tree of One Card

Every item in the list renders this exact tree:

```
Card  (rounded surface with shadow)
  └── Padding  (breathing room inside the card)
        └── Column  (stacks children vertically)
              ├── Text  → post.title  (bold, large)
              ├── SizedBox  (vertical gap)
              ├── Text  → post.content
              ├── SizedBox  (vertical gap)
              └── Row  (lays children horizontally)
                    ├── Text  → post.author  (left side)
                    └── Text  → post.date    (right side)
```

---

## 6. Widget Quick Reference

### `Card`
Rounded surface with a shadow. Wraps one list item.
```dart
Card(
  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),  // space outside
  color: Theme.of(context).colorScheme.primaryContainer,       // themed color
  child: ...,
)
```

### `Padding`
Adds space inside a widget between its edge and its child.
```dart
Padding(
  padding: EdgeInsets.all(16),                          // all 4 sides equal
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), // pairs of sides
  padding: EdgeInsets.only(top: 8, left: 12),           // specific sides
  child: ...,
)
```

### `Column`
Stacks children top to bottom.
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,  // align children to the left
  children: [ Widget1(), Widget2(), Widget3() ],
)
```
| `crossAxisAlignment` | Effect |
|---|---|
| `CrossAxisAlignment.start` | Left-aligned |
| `CrossAxisAlignment.center` | Center-aligned |
| `CrossAxisAlignment.end` | Right-aligned |

### `Row`
Lays children left to right.
```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween, // push children to edges
  children: [ Widget1(), Widget2() ],
)
```
| `mainAxisAlignment` | Effect |
|---|---|
| `MainAxisAlignment.spaceBetween` | First item left, last item right |
| `MainAxisAlignment.center` | All items in the center |
| `MainAxisAlignment.start` | All items packed to the left |

### `SizedBox`
Invisible box for adding fixed gaps.
```dart
SizedBox(height: 8)   // vertical gap — use inside Column
SizedBox(width: 8)    // horizontal gap — use inside Row
```

### `Text`
```dart
Text('Hello')

Text(
  post.title,
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimaryContainer,
  ),
)
```

### Displaying `DateTime` as a String
```dart
// String interpolation with $ — the only way to mix variables into a string
'${post.date.year}-${post.date.month}-${post.date.day}'

// post.date.year  → 2025
// post.date.month → 1
// post.date.day   → 1
// result          → "2025-1-1"
```

---

## 7. Theming Your Card Correctly

❌ **Old/legacy — does NOT use your seedColor:**
```dart
color: Theme.of(context).primaryColorLight
```

✅ **Material 3 — generated from your seedColor:**
```dart
color: Theme.of(context).colorScheme.primaryContainer
```

| `colorScheme` property | Use for |
|---|---|
| `primaryContainer` | Card background |
| `onPrimaryContainer` | Text/icons ON TOP of the card |
| `primary` | Buttons, active elements |
| `surface` | Neutral background |

**The rule:** if your card color is `X`, the text inside should be `onX`.

---

## 8. Pull to Refresh — `RefreshIndicator`

Wrap your `ListView.builder` in a `RefreshIndicator` to add pull-to-refresh.

```dart
RefreshIndicator(
  onRefresh: () async {
    // re-fetch or reset your data here
    // must be async — Flutter spins the indicator until this completes
  },
  child: ListView.builder(
    itemCount: posts.length,
    itemBuilder: (context, index) { ... },
  ),
)
```

> `onRefresh` must be `async`. Flutter shows the spinner until the Future completes.

---

## 9. Which List Widget to Use

| Widget | Use when |
|---|---|
| `ListView.builder` | Rendering a `List<T>` — use this 99% of the time |
| `ListView(children: [...])` | Small, fixed number of hardcoded widgets |
| `Column(children: [...])` | Content that does NOT need to scroll |

---

## 10. Folder Structure for This Feature

```
lib/
├── models/
│   └── post/
│       └── post.model.dart      ← shape of one post
└── screens/
    └── home/
        └── home.screen.dart     ← list data + ListView.builder
```

---

## Checklist: Rendering a List from Scratch

- [ ] Create the model class with `final` fields and a `const` constructor
- [ ] Create a `List<YourModel>` with fake data inside `build()`
- [ ] Use `ListView.builder` with `itemCount: list.length`
- [ ] Inside `itemBuilder`, do `final item = list[index]`
- [ ] Return exactly one widget (e.g. `Card`) from `itemBuilder`
- [ ] Use `Column` to stack content inside the card vertically
- [ ] Use `Row` with `mainAxisAlignment.spaceBetween` for author + date
- [ ] Use `SizedBox` for spacing between elements
- [ ] Use `colorScheme.primaryContainer` for card color (not `primaryColorLight`)
- [ ] Use `colorScheme.onPrimaryContainer` for text color inside the card
- [ ] Wrap `ListView.builder` in `RefreshIndicator` for pull-to-refresh