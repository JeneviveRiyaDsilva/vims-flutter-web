import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCGZAcidPGNicgmxek0de61sQn6BYGDoZY",
      authDomain: "inventoryapp-7f192.firebaseapp.com",
      projectId: "inventoryapp-7f192",
      storageBucket: "inventoryapp-7f192.appspot.com",
      messagingSenderId: "299364986508",
      appId: "1:299364986508:web:3dca03e7427e4c967e95a9",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vendor & Inventory Management System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const HomeScreen(),
    );
  }
}
