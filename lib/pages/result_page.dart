import 'package:flutter/material.dart';
import 'category_page.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int total;

   const ResultPage({super.key, required this.score,required this.total});

  @override
  Widget build(BuildContext context) {
    final percent = ((score / total) * 100).toInt();

    return Scaffold(
      appBar: AppBar(title: Text("Results")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your Score", style: TextStyle(fontSize: 22)),
            SizedBox(height: 10),
            Text("$score / $total", style: TextStyle(fontSize: 40)),
            SizedBox(height: 10),
            Text("$percent%"),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Back to Categories"),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => CategoryPage()),
                  (route) => false,
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
