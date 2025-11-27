import 'package:flutter/material.dart';
import '../data/question_bank.dart';
import 'quiz_page.dart';

class SubcategoryPage extends StatelessWidget {
  final String category;

  const SubcategoryPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final subs = questionBank[category]!.keys.toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: subs.length,
        itemBuilder: (context, i) {
          final sub = subs[i];
          return Card(
            child: ListTile(
              title: Text(sub),
              onTap: () {
                // Convert List<Question> -> List<Map<String, dynamic>> for QuizPage
                final questions = questionBank[category]![sub]!
                    .map((q) => {
                          "question": q.text,
                          "options": q.options,
                          "answer": q.options[q.correctIndex], // use correctIndex
                        })
                    .toList();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(
                      title: "$category > $sub",
                      questions: questions,
                    ),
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
