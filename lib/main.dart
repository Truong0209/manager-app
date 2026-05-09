import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'user_list_screen.dart';
import 'user_form_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCGd0vQtyPu8PmTBaafyC0W9QBKh6JFLhg",
      authDomain: "quanlynguoidung-48cbe.firebaseapp.com",
      projectId: "quanlynguoidung-48cbe",
      storageBucket: "quanlynguoidung-48cbe.firebasestorage.app",
      messagingSenderId: "1029972088735",
      appId: "1:1029972088735:web:2afe5334df74c610b0cfaa",
      measurementId: "G-FMSFRG5T8Z", // Có thể thêm hoặc không vì Flutter Web đôi khi không cần cái này
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Management',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const UserListScreen(),
    );
  }
}