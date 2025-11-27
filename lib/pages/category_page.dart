import 'package:flutter/material.dart';
import '../data/question_bank.dart';
import 'subcategory_page.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final categories = questionBank.keys.toList();

    return Scaffold(
      appBar: AppBar(title: Text("Choose Category")),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: categories.length,
        itemBuilder: (context, i) {
          final cat = categories[i];
          return Card(
            child: ListTile(
              title: Text(cat, style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SubcategoryPage(category: cat),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
