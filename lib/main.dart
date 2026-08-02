import 'package:app_a/screens/first_screen.dart';
import 'package:app_a/screens/list_product_screen.dart';
import 'package:app_a/screens/multiple_post_screen.dart';
import 'package:app_a/screens/search_screen.dart';
import 'package:app_a/screens/single_product_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SearchScreen(),
    );
  }
}

