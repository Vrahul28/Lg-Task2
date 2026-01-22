import 'package:flutter/material.dart';

class CustomButtons extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  const CustomButtons({
    required this.text,
    required this.onPressed,
    super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
    );
  }
}
