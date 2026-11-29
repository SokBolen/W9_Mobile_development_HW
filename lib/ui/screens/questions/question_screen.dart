import 'package:flutter/material.dart';
import '../../../model/question.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key, required this.onAnswerSelected, required this.question});

  final ValueChanged<String> onAnswerSelected;
  final Question question;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question title
          Align(
            child: Text(
              question.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30),

          // THIS NEEDS TO BE CHANGED WITH THE REAL ANSWERS
          // QuestionButton(question.possibleAnswers,
          //     onTap: () => onAnswerSelected(question.goodAnswer)),
          // QuestionButton(question.,
          //     onTap: () => onAnswerSelected(question.goodAnswer)),
          // QuestionButton(question.title,
          //     onTap: () => onAnswerSelected(question.possibleAnswers)),
          ...question.possibleAnswers.map((answer) {
            return QuestionButton(
              answer,
              onTap: () => onAnswerSelected(answer),
            );
          }),  

        ],
      ),
    );
  }
}

class QuestionButton extends StatelessWidget {
  const QuestionButton(this.title, {super.key, required this.onTap});

  final String title;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          backgroundColor: Colors.blue[300],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
