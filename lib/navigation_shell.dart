import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationShell extends StatelessWidget {
  final Widget child;
  NavigationShell({super.key, required this.child});

  final _tabs = ['/', '/settings'];


  int _currentIndex(BuildContext context) {
    String location = GoRouterState.of(context).uri.toString();
    int currentIndex = _tabs.indexOf(location);
    return currentIndex < 0 ? 0 : currentIndex;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'SETTINGS')
        ],
        currentIndex: _currentIndex(context),
        onTap: (index) { context.go(_tabs[index]); },
      )
    );
  }
}