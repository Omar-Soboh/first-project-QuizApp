import 'package:flutter/material.dart';
import 'package:second_project/models/question_model.dart';
import 'package:second_project/widgets/answer_item.dart';

int choosenIndex = -1;

class QuestionItem extends StatefulWidget {
  final QuestionModel questionModel;
  final int questionIndex;
  QuestionItem({
    super.key,
    required this.questionModel,
    required this.questionIndex,
  }) {
    choosenIndex = -1;
  }

  @override
  State<QuestionItem> createState() => _QuestionItemState();
}

class _QuestionItemState extends State<QuestionItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.questionModel.titleQuestion,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "Answer and get point",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Step ${widget.questionIndex + 1}",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: " of ${questions.length}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.copyWith(color: Colors.black26),
                ),
              ],
            ),
          ),
          const Divider(thickness: 2, color: Colors.black12),
          const SizedBox(height: 25),
          Column(
            children: List.generate(
              widget.questionModel.answers.length,
              (index) => AnswerItem(
                answerModel: widget.questionModel.answers[index],
                isChoosen: choosenIndex == index,
                onTap: () {
                  setState(() {
                    choosenIndex = index;
                  });
                },
              ),
            ),
          ),
          
        ],
      ),
    );
  }
}
