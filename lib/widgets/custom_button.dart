import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  const CustomButton({required this.onPressed, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 50),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          border: Border.all(width: 2, color: Colors.black),
          borderRadius: BorderRadius.circular(20),
        ),

        height: 50,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
