import 'package:flutter/material.dart';

class TotalPage extends StatelessWidget {
  final int totalScore;
  final VoidCallback onPressed;
  const TotalPage({
    super.key,
    required this.totalScore,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "congratulations!",
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            "Total Score: $totalScore",
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              color: Colors.black54,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              onPressed: onPressed,
              child: Text(
                "Start",
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  // fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
