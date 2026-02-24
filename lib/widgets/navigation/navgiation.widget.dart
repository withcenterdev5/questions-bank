import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

class Navigation extends StatelessWidget {
  const Navigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .start,
      children: [
        const SizedBox(height: 200),
        Icon(Icons.favorite, size: 80.0),
        const SizedBox(height: 50),
        FilledButton(onPressed: (){ context.go('/'); context.pop();}, child: Text("H O M E")),
        FilledButton(onPressed: (){ context.go('/profile'); context.pop();}, child: Text("P R O F I L E")),
        FilledButton(onPressed: (){ context.go('/settings'); context.pop();}, child: Text("S E T T I N G S")),
      ],
    );
  }
}