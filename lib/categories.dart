import 'package:book_app/category-books-screen.dart';
import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
 Categories({super.key});
  final List <Map<String,dynamic>> categories = [
    {
      'name':"Programming",
      'icon':Icons.code,
      'color':const Color.fromARGB(248, 117, 172, 185),
      'iconColor':Colors.blue
    },
    {
      'name':"Mystery",
      'icon':Icons.psychology,
      'color':const Color.fromARGB(248, 155, 207, 125),
      'iconColor':const Color.fromARGB(255, 68, 243, 33)
    },
    {
      'name':"Fantasy",
      'icon':Icons.auto_awesome,
      'color':const Color.fromARGB(248, 240, 185, 114),
      'iconColor':const Color.fromARGB(255, 197, 114, 36)
    },
    {
      'name':"Science",
      'icon':Icons.science,
      'color':const Color.fromARGB(248, 199, 121, 176),
      'iconColor':Colors.pink
    },

  ];
// we add a sized box to define height of the listview this is
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 145,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder:(context,index){
          final category = categories[index];
          return InkWell(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return CategoryBooksScreen(categoryName: category['name']);
                  },
                ),
              );
            },
            child: Container(
              width: 120,
               margin: const EdgeInsets.all(10),
               decoration: BoxDecoration(
                color: category['color'],
                borderRadius: BorderRadius.circular(12),
               ),
              
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children:
              
               [
             
              Icon(category['icon'],
              color: category['iconColor'],),
                SizedBox(height: 8,),
                Text(category['name'])
              ],),
            ),
          );
          
        } ,
        
        ),
    );
  }
}