import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MediSlotApp());
}

class MediSlotApp extends StatelessWidget {
  const MediSlotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MediSlot AI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xff7b6fd6),
      ),
      home: const LoginScreen(), // const OK now
    );
  }
}
