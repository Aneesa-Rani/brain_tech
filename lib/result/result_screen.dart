import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';
import '../screens/question_screen/questions.dart';


class ResultScreen extends StatefulWidget {
  final int score;
  final int total;

  const ResultScreen({super.key, required this.score, required this.total});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late ConfettiController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ConfettiController(duration: const Duration(seconds: 3));

    if ((widget.score / widget.total) * 100 >= 80) {
      _controller.play(); // Celebrate if score is good 🎉
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get message {
    double percent = (widget.score / widget.total) * 100;
    if (percent == 100) return '🧠 Genius Mode Activated!';
    if (percent >= 80) return '🎯 Brilliant Brain!';
    if (percent >= 60) return '👏 Well Done!';
    if (percent >= 40) return '🤓 Keep Practicing!';
    return '💪 Try Again!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A40),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🎉 Confetti Celebration
          ConfettiWidget(
            confettiController: _controller,
            blastDirection: pi / 2,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            maxBlastForce: 20,
            minBlastForce: 10,
            gravity: 0.1,
            colors: const [Colors.pink, Colors.blue, Colors.yellow],
          ),

          // 🧠 Result Body
          Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🎉 Quiz Completed!',
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Your Score: ${widget.score} / ${widget.total}',
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.amberAccent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 40),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const QuizScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'Restart Quiz 🔁',
                      style: TextStyle(color: Color(0xFF1A1A40), fontSize: 16),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
