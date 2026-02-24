import 'package:code_without_ai/widgets/navigation/navgiation.widget.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Navigation(),
    );
  }
}