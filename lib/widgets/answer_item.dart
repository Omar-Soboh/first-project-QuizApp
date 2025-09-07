import 'package:flutter/material.dart';
import 'package:second_project/models/answer_model.dart';

class AnswerItem extends StatelessWidget {
  final AnswerModel answerModel;
  final VoidCallback onTap;
  final bool isChoosen;
  const AnswerItem({
    super.key,
    required this.answerModel,
    required this.onTap,
    this.isChoosen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: InkWell(
          onTap: () {
            answerModel.onTap();
            onTap();
          },
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: (isChoosen) ? Colors.green : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (isChoosen) ? Colors.white : Colors.black26,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25.0,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.color_lens,
                    // Icons.add,
                    color: (isChoosen) ? Colors.white : Colors.black,
                    size: 30,
                  ),
                  const SizedBox(width: 25),
                  Text(
                    answerModel.titleAnswer,
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: (isChoosen) ? Colors.white : Colors.black,
                      fontSize: 20,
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
