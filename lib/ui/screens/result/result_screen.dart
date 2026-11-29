import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.onReStartPressed, required this.score, required this.totalQuestions, required this.questions, required this.userAnswers});

  final VoidCallback onReStartPressed;
  final int score;
  final int totalQuestions;
  final List<Question> questions;
  final List<String> userAnswers;



  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score out of $totalQuestions!",
              style: const TextStyle(fontSize: 25, color: Colors.white),
              textAlign: TextAlign.center,
              ),
          const SizedBox(height: 30),

          ...List.generate(questions.length, (index){
            final question = questions[index];
            final userAnswer = userAnswers[index];

            final isCorrect = userAnswer == question.goodAnswer;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(color: const Color(0xFFF5F0F8), borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: isCorrect ? Colors.blue : Colors.pink,
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded( 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ) ,
                      ),

                      Text(
                        "Your answer: $userAnswer",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      )
                    ],
                  ))
                ],),
            );
          }),
          
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          )
        ],
      ),
    );
  }
}
