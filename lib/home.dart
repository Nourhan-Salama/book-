import 'package:book_app/home_content.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  List<String> PageTitles = [
    'Home',
    'Search',
    'fav',
    'my library',
    'notes'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:selectedIndex==0 ?HomeContent():Center(
        child: Text(
          PageTitles[selectedIndex]
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20)
        ),
        child: NavigationBar(
          backgroundColor: Colors.blueAccent,
          destinations:[
            NavigationDestination(icon:Icon(Icons.home) , label:'Home'),
             NavigationDestination(icon:Icon(Icons.search) , label:'Search'),
        NavigationDestination(icon:Icon(Icons.favorite) , label:'Favorite'),
        ],
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex=index;
          });
          
        },
        selectedIndex: selectedIndex,
        ),
      ),
  

    );
  }
}