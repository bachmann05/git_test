import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Namecomponent extends StatelessWidget{

  final String texte;
  final TextEditingController controller;


  const Namecomponent({super.key, required this.texte, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: 'Name',
        border: OutlineInputBorder(),
      ),
    );
  }

}