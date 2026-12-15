import 'package:book_app/app.dart';
import 'package:book_app/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => BookProvider(),
    child: BookDiscoveryApp(),
  ));
}
