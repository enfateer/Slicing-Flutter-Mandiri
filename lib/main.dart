import 'package:ca_store/views/boarding_page.dart';
import 'package:ca_store/views/category_page.dart';
import 'package:ca_store/views/home_page.dart';
import 'package:ca_store/views/signin_page.dart';
import 'package:ca_store/views/signup_page.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BoardingPage()
    );
  }
}


