import 'package:flutter/material.dart';
import 'widgets/posts_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Posts API Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3F51B5), // Indigo
          foregroundColor: Colors.white, // Title & icons
          elevation: 0,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const PostListScreen(),
    );
  }
}
