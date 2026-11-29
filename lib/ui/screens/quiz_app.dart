import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum Screen{welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;
  


  const QuizApp({super.key, required this.quizService, });

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.welcome;
  int currentQuestionIndex = 0;
  int score = 0;
  List<String> userAnswers =[];
  
  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentScreen = Screen.question;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    final currentQuestion = widget.quizService.quiz.questions[currentQuestionIndex];

    if (answer == currentQuestion.goodAnswer){
      score++;
    }
    userAnswers.add(answer);
    setState(() {
      if (currentQuestionIndex < widget.quizService.quiz.questions.length -1) {
        currentQuestionIndex ++;
      }else{
        currentScreen = Screen.result;
      }
      
    });
    
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      currentQuestionIndex =0;
      score =0;
      userAnswers.clear();
      currentScreen = Screen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          // child: WelcomeScreen(
          //   title: quizService.quiz.title,
          //   onStartPresssed: onStartPressed,
          // ),
          child: switch (currentScreen) {
            Screen.welcome => WelcomeScreen(
              title:widget.quizService.quiz.title , 
              onStartPresssed:onStartPressed
            ),
            Screen.question => QuestionScreen(
              onAnswerSelected: onAnswerSelected, 
              question: widget.quizService.quiz.questions[currentQuestionIndex] 
            ),
            Screen.result => ResultScreen(
              score: score,
              totalQuestions: widget.quizService.quiz.questions.length,
              onReStartPressed: onReStartPressed,  
              questions: widget.quizService.quiz.questions,
              userAnswers: userAnswers,
              ),
          },
        ),
      ),
    );
  }
}
