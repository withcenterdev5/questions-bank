import 'package:code_without_ai/models/user/user.model.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user });
  final User user; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text("Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const CircleAvatar(
              radius: 80.0,
              child: Icon(Icons.person_outlined, size: 80,),
            ), 
            const SizedBox(height: 20),
            Text(user.name),
            const SizedBox(height: 10,),
            Text(user.email)
          ],
        ),
      ),
    );
  }
}