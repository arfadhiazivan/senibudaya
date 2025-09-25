import 'package:budaya/presentation/screen/home_dashboard.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const BudayaKitaApp());
}

class BudayaKitaApp extends StatelessWidget {
  const BudayaKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BudayaKita',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomeDashboard(),
    );
  }
}
