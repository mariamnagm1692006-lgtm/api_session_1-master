import 'package:flutter/material.dart';
import 'package:untitled1/data/api/api_helper.dart';
import 'package:untitled1/presention/articles_screen.dart';

void main() {
  runApp(const MyApp());


}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ArticlesScreen(),
    );
  }
}
