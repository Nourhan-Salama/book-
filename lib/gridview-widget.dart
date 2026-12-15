import 'package:flutter/material.dart';


class GridViewWidget extends StatelessWidget {
  GridViewWidget({super.key,required this.books});
  // we need to add list books and pass it to constructor 
  List <Map<String,dynamic>> books;


  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: books.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 245
        ),

       itemBuilder: (context, index) {
        final book = books[index];

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 115,
                  width: double.infinity,
                  color: const Color(0xFFDCE8FF),
                  child: const Icon(
                    Icons.book,
                    size: 52,
                    color: Colors.blueAccent,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                book['title'] ?? 'Unknown Title',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                book['author'] ?? 'Unknown Author',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),

              const Spacer(),

              Text(
                book['category'] ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF6558D9),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },);
  }
}