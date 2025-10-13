import 'package:flutter/material.dart';
import 'package:kickoffastu/bottom_nav.dart';
import 'package:kickoffastu/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KICK-OFF',
      home: MyBottomNavBar(),
    );
  }
}
