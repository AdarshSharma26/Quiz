import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.buttonText, this.onTap, {super.key});
  final String buttonText;
  final Function() onTap;

  @override
  Widget build(context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        padding:const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
        ),
      child: Text(buttonText, textAlign: TextAlign.center,));
  }
}
