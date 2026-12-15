import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
 Categories({super.key});
  final List <Map<String,dynamic>> categories = [
    {
      'name':"Programming",
      'icon':Icons.code,
      'color':const Color.fromARGB(248, 245, 241, 241),
      'iconColor':Colors.blue
    },
    {
      'name':"Programming",
      'icon':Icons.code,
      'color':const Color.fromARGB(248, 245, 241, 241),
      'iconColor':Colors.blue
    },
    {
      'name':"Programming",
      'icon':Icons.code,
      'color':const Color.fromARGB(248, 245, 241, 241),
      'iconColor':Colors.blue
    },
    {
      'name':"Programming",
      'icon':Icons.code,
      'color':const Color.fromARGB(248, 245, 241, 241),
      'iconColor':Colors.blue
    },

  ];
// we add a sized box to define height of the listview this is required 
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder:(context,index){
          final category = categories[index];
          return Container(
             margin: const EdgeInsets.only(right: 15),
            
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
            
             [
           
            Icon(category['icon']),
              SizedBox(height: 8,),
              Text(category['name'])
            ],),
          );
          
        } ,
        
        ),
    );
  }
}