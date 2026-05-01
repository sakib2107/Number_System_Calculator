import 'package:flutter/material.dart';

class ResultBox extends StatelessWidget {
  final String result;
  final String error;

  const ResultBox({
    super.key,
    required this.result,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: error.isNotEmpty
            ? Text(
          error,
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.w600,
          ),
        )
            : Text(
          result.isEmpty ? "Result will appear here" : result,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}