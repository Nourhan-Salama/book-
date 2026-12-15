import 'package:flutter/material.dart';

class BookProvider extends ChangeNotifier {

  final List <Map<String,dynamic>> books = [
    {
      'category': "Programming",
      'author':"NOOR",
      'icon':Icons.code,
      'title':"Flutter",
      'color':Colors.blue

    },
     {
      'category': "Fantasy",
      'author':"Omnia",
      'icon': Icons.auto_awesome,
    'title': "Fantasy Book",
    'color': Colors.purple,

    },
     {
      'category': "Science",
      'author':"ALi",
      'icon':Icons.science,
      'title':"Science Book",
      'color':const Color.fromARGB(255, 172, 94, 182)

    },
     {
      'category': "Mystery",
      'author':"Hamza",
      'icon':Icons.psychology,
      'title':"Mystery Book",
      'color':const Color.fromARGB(255, 73, 141, 57)

    }
  ];

bool isLoading = false;

String? errorMessage;

List<Map<String, dynamic>> randomBooks = [];

List<Map<String, dynamic>> categoryBooks = [];


Future<void> loadRandomBooks() async {
  isLoading = true;
  errorMessage = null;
  notifyListeners();

  try {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    final shuffledBooks = [...books]..shuffle();

    randomBooks = shuffledBooks.take(4).toList();

    isLoading = false;
    notifyListeners();
  } catch (e) {
    errorMessage = 'Failed to load books';
    isLoading = false;
    notifyListeners();
  }
}
Future<void> loadCategoryBooks(String category) async {
  isLoading = true;
  errorMessage = null;
  notifyListeners();

  try {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    categoryBooks = books
        .where((book) => book['category'] == category)
        .toList();

    isLoading = false;
    notifyListeners();
  } catch (e) {
    errorMessage = 'Failed to load category books';
    isLoading = false;
    notifyListeners();
  }
}
}