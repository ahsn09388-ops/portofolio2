
import 'package:flutter/material.dart';

class BookDetailsScreen extends StatelessWidget {
  final String title;
  final String author;
  final String image;
  final String description;
  final VoidCallback onFavorite;
  final VoidCallback onAddToCart;

  const BookDetailsScreen({
    Key? key,
    required this.title,
    required this.author,
    required this.image,
    required this.description,
    required this.onFavorite,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(image, height: 250),
              ),
            ),
            SizedBox(height: 20),
            Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("by $author", style: TextStyle(fontSize: 18, color: Colors.grey[700])),
            SizedBox(height: 20),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                onFavorite();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تمت إضافة الكتاب إلى المفضلة ❤️")),
                );
              },
              icon: Icon(Icons.favorite),
              label: Text("إضافة إلى المفضلة"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                onAddToCart();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تمت إضافة الكتاب إلى العربة 🛒")),
                );
              },
              icon: Icon(Icons.add_shopping_cart),
              label: Text("إضافة إلى العربة"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
