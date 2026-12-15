import 'package:book_app/home.dart';
import 'package:flutter/material.dart';

class BookDiscoveryApp extends StatelessWidget {
  const BookDiscoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Discovery App',
      home: Home(),
    );
  }
}