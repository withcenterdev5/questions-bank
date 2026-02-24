import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  AppShell({super.key, required this.child});
  final Widget child;

  final _tabs = ['/','/explore','/settings'];
  
  int _currentIndex(BuildContext context){
    String location = GoRouterState.of(context).uri.toString();
    int currentIndex = _tabs.indexOf(location);
    return currentIndex < 0 ? 0 : currentIndex;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex(context),
        onTap: (index) {
          context.go(_tabs[index]);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ]),
    );
  }
}