import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  String _profile;
  ProfilePage({super.key, required String profile}) : _profile = profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),
      body: Center(child: Text("Username anda, ${_profile}")),
    );
  }
}
