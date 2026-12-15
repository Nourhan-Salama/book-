import 'package:book_app/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoryBooksScreen extends StatefulWidget {
  const CategoryBooksScreen({super.key, required this.categoryName});
  final String categoryName;

  @override
  State<CategoryBooksScreen> createState() => _CategoryBooksScreenState();
}

class _CategoryBooksScreenState extends State<CategoryBooksScreen> {
  @override
  void initState() {
    
    WidgetsBinding.instance.addPostFrameCallback((_) {

  context.read<BookProvider>().loadCategoryBooks(widget.categoryName);
});
  }
  // build category books section 
  // it will be similar to the buildBooksSection method in the HomeContent widget
  
  @override
  Widget build(BuildContext context) {

    

    return Scaffold(
      // add the app bar with the category name as title
      // add buildCategoryBooksSection widget to the body of the scaffold
    );
  }
}