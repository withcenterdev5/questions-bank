import 'package:code_without_ai/router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavigation extends StatelessWidget {
  const ScaffoldWithNavigation({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        indicatorColor: Theme.of(context).primaryColor,
        destinations: destinations.map((destination) => NavigationDestination(
          icon: Icon(destination.icon), 
          label: destination.label, 
          selectedIcon: Icon(
            destination.icon, 
            color: Colors.white,
          ),
        )).toList(),
      ),
    );
  }
}