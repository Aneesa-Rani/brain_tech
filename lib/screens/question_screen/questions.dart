import 'package:flutter/material.dart';
import '../../result/result_screen.dart';
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedIndex;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What does CPU stand for?',
      'options': ['Central Process Unit', 'Central Processing Unit', 'Computer Personal Unit', 'Control Processing Unit'],
      'answerIndex': 1,
    },
    {
      'question': 'Flutter is mainly used for?',
      'options': ['Data Science', 'Mobile App Development', 'Game Development', 'Cyber Security'],
      'answerIndex': 1,
    },
    {
      'question': 'Which programming language is used in Flutter?',
      'options': ['Java', 'Kotlin', 'Dart', 'Swift'],
      'answerIndex': 2,
    },
    {
      'question': 'What does UI stand for?',
      'options': ['User Internet', 'User Interface', 'Unique Input', 'Universal Input'],
      'answerIndex': 1,
    },
    {
      'question': 'Which company developed Flutter?',
      'options': ['Apple', 'Microsoft', 'Facebook', 'Google'],
      'answerIndex': 3,
    },
    {
      'question': 'What symbol is used to define a class in Dart?',
      'options': ['class', 'function', 'define', 'struct'],
      'answerIndex': 0,
    },
    {
      'question': 'What is the entry point of a Flutter app?',
      'options': ['main()', 'init()', 'start()', 'run()'],
      'answerIndex': 0,
    },
    {
      'question': 'What does IDE stand for?',
      'options': ['Internal Development Engine', 'Integrated Development Environment', 'Internet Debug Extension', 'Input Development Editor'],
      'answerIndex': 1,
    },
    {
      'question': 'Which widget is used for layouts in Flutter?',
      'options': ['Container', 'Column', 'Row', 'All of these'],
      'answerIndex': 3,
    },
    {
      'question': 'Which one is a state management technique in Flutter?',
      'options': ['Riverpod', 'Redux', 'Provider', 'All of the above'],
      'answerIndex': 3,
    },
  ];

  void _nextQuestion() {
    if (_selectedIndex == null) return;

    if (_selectedIndex == _questions[_currentQuestionIndex]['answerIndex']) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedIndex = null;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(score: _score, total: _questions.length),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _questions[_currentQuestionIndex];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A40),
        title: const Text('Quiz Rush', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Q${_currentQuestionIndex + 1}/${_questions.length}',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              current['question'],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...List.generate(current['options'].length, (index) {
              final isSelected = _selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF1A1A40) : Colors.white,
                    border: Border.all(color: const Color(0xFF1A1A40)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    current['options'][index],
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected ? Colors.white : const Color(0xFF1A1A40),
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: const Text('Next', style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
