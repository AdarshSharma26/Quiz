import 'package:app/data/questions.dart';
import 'package:app/result_screen.dart';
import 'package:flutter/material.dart';

import 'package:app/landing_page.dart';

import 'package:app/questions_screen.dart';

const colors = [Colors.black, Colors.blueGrey];

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers = [];
  Widget? activeScreen;

  @override
  void initState() {
    activeScreen = LandingPage(switchScreen);
    super.initState();
  }

  void switchScreen() {
    setState(() {
      activeScreen = QuestionsScreen(chooseAnswer);
    });
  }

  void chooseAnswer(String answer) {
    if (selectedAnswers.length == questions.length - 1) {
      setState(() {
        activeScreen = ResultScreen(selectedAnswers, restartQuiz);
      });
    }
    selectedAnswers.add(answer);
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      activeScreen = LandingPage(switchScreen);
    });
  }

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
            ),
            child: activeScreen),
      ),
    );
  }
}
