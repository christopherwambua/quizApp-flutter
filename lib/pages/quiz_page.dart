import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  final String title;
  final List<Map<String, dynamic>> questions;

  const QuizPage({super.key, required this.title, required this.questions});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;
  bool answered = false;

  // QUESTIONS BY CATEGORY
  final Map<String, List<Map<String, dynamic>>> questionsByCategory = {
    "Football (European)": [
      {
        "question": "Who won the 2023 Ballon d'Or?",
        "options": ["Messi", "Haaland", "Mbappe", "Lewandowski"],
        "answer": "Messi",
      },
      {
        "question": "Which country won Euro 2020?",
        "options": ["Italy", "England", "Spain", "France"],
        "answer": "Italy",
      },
    ],

    "Basketball": [
      {
        "question": "Which team won the 2023 NBA Finals?",
        "options": ["Heat", "Nuggets", "Lakers", "Celtics"],
        "answer": "Nuggets",
      },
    ],

    "Athletics": [
      {
        "question": "Who holds the 100m world record?",
        "options": ["Bolt", "Tyson Gay", "Powell", "Blake"],
        "answer": "Bolt",
      },
    ],

    "Planets": [
      {
        "question": "Which planet is known as the Red Planet?",
        "options": ["Earth", "Mars", "Jupiter", "Venus"],
        "answer": "Mars",
      },
    ],

    "Heavenly Bodies": [
      {
        "question": "What is the closest star to Earth?",
        "options": ["Alpha Centauri", "Betelgeuse", "The Sun", "Sirius"],
        "answer": "The Sun",
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final questions = questionsByCategory[widget.title]!;
    final question = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black87,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // QUESTION TEXT
            Text(
              question["question"],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // OPTIONS LIST
            ...question["options"].map<Widget>((option) {
              bool correct = option == question["answer"];

              return GestureDetector(
                onTap: answered
                    ? null
                    : () {
                        setState(() {
                          answered = true;
                          if (correct) score++;
                        });
                      },
                child: Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: answered
                        ? correct
                              ? Colors.green
                              : Colors.red
                        : Colors.white,
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(option, style: TextStyle(fontSize: 18)),
                ),
              );
            }).toList(),

            Spacer(),

            // NEXT BUTTON
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                onPressed: answered
                    ? () {
                        if (currentIndex < questions.length - 1) {
                          setState(() {
                            currentIndex++;
                            answered = false;
                          });
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResultPage(score: score),
                            ),
                          );
                        }
                      }
                    : null,
                child: Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final int score;
 const  ResultPage({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Results"), backgroundColor: Colors.black),
      body: Center(
        child: Text(
          "Your Score: $score",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
