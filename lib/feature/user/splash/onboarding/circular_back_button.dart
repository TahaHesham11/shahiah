import 'package:flutter/material.dart';

class CircularBackButton extends StatelessWidget {
  final double progress; // Value between 0.0 and 1.0
  final VoidCallback onPressed;

  const CircularBackButton({
    super.key,
    required this.progress,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 60,
          height: 60,
          child: CircularProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade300,
            color: Colors.red,
            strokeWidth: 4,
          ),
        ),
        ClipOval(
          child: Material(
            color: Colors.red,
            child: InkWell(
              onTap: onPressed,
              child: const SizedBox(
                width: 50,
                height: 50,
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
