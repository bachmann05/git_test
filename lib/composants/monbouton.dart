import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Monbouton extends StatelessWidget{
  final String texte;
  final VoidCallback onPressed;

  Monbouton({super.key, required this.texte, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero
          )
      ),
      child: Text(
        "Login",
        style: TextStyle(
          fontSize: 22,
          color: Colors.white,
        ),
      ),
    );
  }
}