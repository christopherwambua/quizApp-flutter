import 'question_model.dart';

final Map<String, Map<String, List<Question>>> questionBank = {
  'Sports': {
    'Football (European)': [
      Question(
        text: 'Which country won Euro 2020?',
        options: ['Italy', 'England', 'Portugal', 'Spain'],
        correctIndex: 0,
      ),
    ],
    'Basketball': [
      Question(
        text: 'How many players per team on court?',
        options: ['4', '5', '6', '7'],
        correctIndex: 1,
      ),
    ],
    'Athletics': [
      Question(
        text: 'Which is a long-distance event?',
        options: ['400m', '100m', '5000m', '200m'],
        correctIndex: 2,
      ),
    ],
  },

  'Extra-terrestrials': {
    'Planets': [
      Question(
        text: 'Which is the Red Planet?',
        options: ['Venus', 'Mars', 'Jupiter', 'Neptune'],
        correctIndex: 1,
      ),
    ],
    'Heavenly Bodies': [
      Question(
        text: 'What is a rocky object between Mars & Jupiter?',
        options: ['Comet', 'Asteroid', 'Nebula', 'Dwarf planet'],
        correctIndex: 1,
      ),
    ],
  }
};
