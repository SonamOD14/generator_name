import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../widgets/number_card.dart';

class HigherLowerPage extends StatefulWidget {
  const HigherLowerPage({super.key});

  @override
  State<HigherLowerPage> createState() => _HigherLowerPageState();
}

class _HigherLowerPageState extends State<HigherLowerPage> {
  final Random random = Random();

  int number1 = 71;
  int number2 = 81;

  int round = 1;
  int correct = 0;
  int incorrect = 0;

  int? selectedNumber;

  // Generate two different random numbers
  void generateNumbers() {
    number1 = random.nextInt(99) + 1;
    number2 = random.nextInt(99) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(99) + 1;
    }
  }

  // Check player's answer
  void checkAnswer(int selected) {
    if (selectedNumber != null) return;

    setState(() {
      selectedNumber = selected;

      int higherNumber = max(number1, number2);

      if (selected == higherNumber) {
        correct++;
      } else {
        incorrect++;
      }
    });
  }

  // Move to next round
  void nextRound() {
    if (selectedNumber == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a number first!')),
      );
      return;
    }

    if (round == 10) {
      showResult();
      return;
    }

    setState(() {
      round++;
      generateNumbers();
      selectedNumber = null;
    });
  }

  // Display final result
  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Game Completed!'),
          content: Text(
            'Correct Answers: $correct\n'
            'Incorrect Answers: $incorrect\n\n'
            'Your Score: $correct / 10',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  round = 1;
                  correct = 0;
                  incorrect = 0;
                  selectedNumber = null;
                  generateNumbers();
                });
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  @override
  Widget build(BuildContext context) {
    int higherNumber = max(number1, number2);

    return Scaffold(
      backgroundColor: Colors.white,

      // App Bar
      appBar: AppBar(
        title: const Text(
          'Higher or Lower',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2863E9),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Round Counter
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F3FC),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'Round $round / 10',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Number Cards
                  Row(
                    children: [
                      NumberCard(
                        number: number1,
                        backgroundColor: const Color(0xFFEFF0FF),
                        textColor: const Color(0xFF102D65),
                        isSelected: selectedNumber == number1,
                        isCorrect: number1 == higherNumber,
                        onTap: () => checkAnswer(number1),
                      ),

                      NumberCard(
                        number: number2,
                        backgroundColor: const Color(0xFFFFEEE5),
                        textColor: const Color(0xFF582A0C),
                        isSelected: selectedNumber == number2,
                        isCorrect: number2 == higherNumber,
                        onTap: () => checkAnswer(number2),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  // Answer Feedback
                  Text(
                    selectedNumber == null
                        ? 'Tap a number'
                        : selectedNumber == higherNumber
                        ? 'Correct Answer!'
                        : 'Incorrect Answer!',
                    style: const TextStyle(fontSize: 20, color: Colors.black87),
                  ),

                  const SizedBox(height: 35),

                  // Score Counter
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Correct: $correct',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(width: 25),

                      Text(
                        'Incorrect: $incorrect',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  // Next Round Button
                  ElevatedButton(
                    onPressed: nextRound,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDDE2FF),
                      foregroundColor: const Color(0xFF172D61),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 35,
                        vertical: 17,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      round == 10 ? 'See Results' : 'Next Round',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}