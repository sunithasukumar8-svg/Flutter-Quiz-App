import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz Master',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const QuizHome(),
    );
  }
}

class QuizHome extends StatefulWidget {
  const QuizHome({super.key});

  @override
  State<QuizHome> createState() => _QuizHomeState();
}

class _QuizHomeState extends State<QuizHome> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool isFinished = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Which language is used for Flutter?',
      'options': ['Java', 'Dart', 'Python', 'C++'],
      'answer': 1,
    },
    {
      'question': 'Which company developed Flutter?',
      'options': ['Google', 'Microsoft', 'Apple', 'Amazon'],
      'answer': 0,
    },
    {
      'question': 'Which keyword creates a constant in Dart?',
      'options': ['var', 'final', 'const', 'static'],
      'answer': 2,
    },
    {
      'question': 'What does UI stand for?',
      'options': [
        'User Information',
        'User Interface',
        'Universal Internet',
        'Unique Input'
      ],
      'answer': 1,
    },
    {
      'question': 'Which widget is used for a vertical layout?',
      'options': ['Row', 'Stack', 'Column', 'Container'],
      'answer': 2,
    },
  ];

  void selectAnswer(int index) {
    if (selectedAnswer != null) return;

    setState(() {
      selectedAnswer = index;

      if (index == questions[currentQuestion]['answer']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
        selectedAnswer = null;
      } else {
        isFinished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      isFinished = false;
    });
  }

  Color optionColor(int index) {
    if (selectedAnswer == null) {
      return const Color(0xFF25243D);
    }

    if (index == questions[currentQuestion]['answer']) {
      return Colors.green.shade700;
    }

    if (index == selectedAnswer) {
      return Colors.red.shade700;
    }

    return const Color(0xFF25243D);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151429),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: isFinished ? resultScreen() : quizScreen(),
        ),
      ),
    );
  }

  Widget quizScreen() {
    final question = questions[currentQuestion];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),

        const Text(
          'QUIZ MASTER',
          style: TextStyle(
            color: Color(0xFFB9A2FF),
            fontSize: 15,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Your Challenge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${currentQuestion + 1}/${questions.length}',
              style: const TextStyle(
                color: Color(0xFFB9A2FF),
                fontSize: 17,
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        LinearProgressIndicator(
          value: (currentQuestion + 1) / questions.length,
          backgroundColor: Colors.white12,
          color: const Color(0xFF9B7BFF),
          minHeight: 7,
          borderRadius: BorderRadius.circular(10),
        ),

        const SizedBox(height: 45),

        const Text(
          'QUESTION',
          style: TextStyle(
            color: Color(0xFFB9A2FF),
            fontSize: 13,
            letterSpacing: 2,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          question['question'],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            height: 1.4,
          ),
        ),

        const SizedBox(height: 35),

        ...List.generate(4, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => selectAnswer(index),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(
                  color: optionColor(index),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selectedAnswer == index
                        ? Colors.white
                        : Colors.white10,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      String.fromCharCode(65 + index),
                      style: const TextStyle(
                        color: Color(0xFFB9A2FF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Text(
                        question['options'][index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (selectedAnswer != null &&
                        index == question['answer'])
                      const Icon(Icons.check_circle,
                          color: Colors.white),
                    if (selectedAnswer == index &&
                        index != question['answer'])
                      const Icon(Icons.cancel, color: Colors.white),
                  ],
                ),
              ),
            ),
          );
        }),

        const Spacer(),

        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: selectedAnswer == null ? null : nextQuestion,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF9B7BFF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: Text(
              currentQuestion == questions.length - 1
                  ? 'Finish Quiz'
                  : 'Next Question',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),
      ],
    );
  }

  Widget resultScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.emoji_events,
            size: 90,
            color: Color(0xFFFFD166),
          ),

          const SizedBox(height: 25),

          const Text(
            'Quiz Completed!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 29,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            '$score / ${questions.length}',
            style: const TextStyle(
              color: Color(0xFFB9A2FF),
              fontSize: 55,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            score == 5
                ? 'Excellent Performance!'
                : score >= 3
                    ? 'Great Job! Keep Learning!'
                    : 'Good Try! Practice More!',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 17,
            ),
          ),

          const SizedBox(height: 40),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: restartQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B7BFF),
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Play Again',
                style: TextStyle(fontSize: 17),
              ),
            ),
          ),
        ],
      ),
    );
  }
}