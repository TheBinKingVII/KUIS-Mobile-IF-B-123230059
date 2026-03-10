import 'package:flutter/material.dart';
import 'package:kuis_prak_mobile/screens/home_page.dart';
import 'package:kuis_prak_mobile/screens/login_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
  }
}
