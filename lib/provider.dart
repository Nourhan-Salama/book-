import 'package:flutter/material.dart';

class BookProvider extends ChangeNotifier{
    final List <Map<String,dynamic>> books = [
    {
      'category': "Programming",
      'author':"NOOR",
      'icon':Icons.code,
      'title':"Flutter",
      'color':Colors.blue

    },
     {
      'category': "Programming",
      'author':"NOOR",
      'icon':Icons.code,
      'title':"Flutter",
      'color':Colors.blue

    },
     {
      'category': "Programming",
      'author':"NOOR",
      'icon':Icons.code,
      'title':"Flutter",
      'color':Colors.blue

    },
     {
      'category': "Programming",
      'author':"NOOR",
      'icon':Icons.code,
      'title':"Flutter",
      'color':Colors.blue

    }
  ];
  bool isLoading = false ;
  String ? errorMsg ;
  List <Map<String,dynamic>> randomBooks = [];
  List <Map<String,dynamic>> categoryBooks = [];

   Future loadedRandomBooks ()  async{
    isLoading = true;
    errorMsg = null;
    notifyListeners();

    try {
      await Future.delayed(
        Duration(seconds: 3)
      );

      final shuffledBooks = [...books]..shuffle();
      randomBooks = shuffledBooks.take(4).toList();
    } catch (e) {
      errorMsg = "something is wrong";
      isLoading = false;
      notifyListeners();
      
    }

   }

   Future loadCategoryBooks (String category)  async{
    isLoading = true;
    errorMsg = null;
    notifyListeners();

    try {
      await Future.delayed(
        Duration(seconds: 3)
      );

     categoryBooks = books.where((book)=>book['categeory']==category).toList();
    } catch (e) {
      errorMsg = "something is wrong";
      isLoading = false;
      notifyListeners();
      
    }

   }

}