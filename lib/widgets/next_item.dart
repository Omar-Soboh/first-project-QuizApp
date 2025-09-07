import 'package:flutter/material.dart';

class NextItem extends StatelessWidget {
  final VoidCallback onPressed;
  const NextItem({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.black12,
          foregroundColor: Colors.white,
        ),
        onPressed: onPressed,
        child: Text(
          "Next",
          style: Theme.of(
            context,
          ).textTheme.bodyLarge!.copyWith(
            color: Colors.white,
            ),
        ),
      ),
    );
  }
}
