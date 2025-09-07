import 'package:flutter/material.dart';
import 'package:second_project/models/question_model.dart';
import 'package:second_project/pages/total_page.dart';
import 'package:second_project/widgets/next_item.dart';
import 'package:second_project/widgets/question_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int i = 0;
  int totalScore = 0;
  int maxTotalScore = questions.length * 10;
  bool showTotalScore = false;

  @override
  Widget build(BuildContext context) {
    showTotalScore = totalScore != maxTotalScore;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: (showTotalScore)
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    QuestionItem(questionModel: questions[i], questionIndex: i),
                    const Spacer(),
                    NextItem(
                      onPressed: () {
                        if (choosenIndex != -1) {
                          if (i < questions.length - 1) {
                            setState(() {
                              i++;
                            });
                          } 
                          setState(() {
                            totalScore += 10;
                          });
                        }
                      },
                    ),
                  ],
                )
              : TotalPage(
                  totalScore: totalScore,
                  onPressed: () {
                    setState(() {
                      totalScore = 0;
                      i = 0;
                    });
                  },
                ),
        ),
      ),
    );
  }
}
