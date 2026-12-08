
import 'package:flutter/material.dart';

class NumberCard extends StatelessWidget {
  final int number;
  final Color backgroundColor;
  final Color textColor;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  const NumberCard({
    super.key,
    required this.number,
    required this.backgroundColor,
    required this.textColor,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 165,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: isSelected
                  ? (isCorrect ? Colors.green : Colors.red)
                  : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                fontSize: 43,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
