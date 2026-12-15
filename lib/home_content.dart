import 'package:book_app/categories.dart';
import 'package:book_app/gridview-widget.dart';
import 'package:book_app/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
    @override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<BookProvider>().loadRandomBooks();
  });
}
 
  Widget buildBooksSection(){
    return Consumer <BookProvider>(
      builder : (context , provider , child){
        // loading state 
        if (provider.isLoading){
          return Center(child: CircularProgressIndicator(),);
        }
      
        // error state
        if (provider.errorMessage != null){
          return Column (
            children: [
              Text(provider.errorMessage!),
              SizedBox(height: 15,),
              ElevatedButton(onPressed:(){
                provider.loadRandomBooks();
              },
              child: Text('Retry'),
              )
            ],
          );
        }
        // we need to add error and success sate 
        return GridViewWidget (books: provider.randomBooks,);
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text('Start your Reading Journey'),
          SizedBox(
            height: 20,
          ),
          Text('Explore by category'),
           SizedBox(
            height: 20,
          ),
          Categories(),
          SizedBox(height: 20,),
          Text("Explore Books"),
          // do not forget to add build books section 
          buildBooksSection(),
        ],
      ),
    );
  }
}