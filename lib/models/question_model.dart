import 'package:flutter/material.dart';
import 'package:second_project/models/answer_model.dart';

class QuestionModel {
  final String titleQuestion;
  final List<AnswerModel> answers;
  const QuestionModel({required this.titleQuestion, required this.answers});
}

List<QuestionModel> questions = [
  QuestionModel(
    titleQuestion: "What is your favorite sport?",
    answers: [
      AnswerModel(titleAnswer: "Football", onTap: () => debugPrint("Football")),
      AnswerModel(
        titleAnswer: "Basketball",
        onTap: () => debugPrint("Basketball"),
      ),
      AnswerModel(
        titleAnswer: "Voleyball",
        onTap: () => debugPrint("Voleyball"),
      ),
      AnswerModel(
        titleAnswer: "Tenesball",
        onTap: () => debugPrint("Tenesball"),
      ),
    ],
  ),
  QuestionModel(
    titleQuestion: "What is your favorite color?",
    answers: [
      AnswerModel(titleAnswer: "red", onTap: () => debugPrint("red")),
      AnswerModel(titleAnswer: "blue", onTap: () => debugPrint("blue")),
      AnswerModel(titleAnswer: "green", onTap: () => debugPrint("green")),
      AnswerModel(titleAnswer: "yellow", onTap: () => debugPrint("yellow")),
    ],
  ),
  QuestionModel(
    titleQuestion: "What is your favorite pet?",
    answers: [
      AnswerModel(titleAnswer: "Dog", onTap: () => debugPrint("Dog")),
      AnswerModel(titleAnswer: "Cat", onTap: () => debugPrint("Cat")),
      AnswerModel(titleAnswer: "Bird", onTap: () => debugPrint("Bird")),
      AnswerModel(titleAnswer: "Fish", onTap: () => debugPrint("Fish")),
    ],
  ),
  QuestionModel(
    titleQuestion: "What is your favorite season?",
    answers: [
      AnswerModel(titleAnswer: "Spring", onTap: () => debugPrint("Spring")),
      AnswerModel(titleAnswer: "Summer", onTap: () => debugPrint("Summer")),
      AnswerModel(titleAnswer: "Autumn", onTap: () => debugPrint("Autumn")),
      AnswerModel(titleAnswer: "Winter", onTap: () => debugPrint("Winter")),
    ],
  ),
  QuestionModel(
    titleQuestion: "What is your favorite fruit?",
    answers: [
      AnswerModel(titleAnswer: "Apple", onTap: () => debugPrint("Apple")),
      AnswerModel(titleAnswer: "Banana", onTap: () => debugPrint("Banana")),
      AnswerModel(titleAnswer: "Orange", onTap: () => debugPrint("Orange")),
      AnswerModel(titleAnswer: "Mango", onTap: () => debugPrint("Mango")),
    ],
  ),
];
