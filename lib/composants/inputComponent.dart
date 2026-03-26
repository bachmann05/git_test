import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/controller.dart';

class InputComponent extends StatelessWidget {
  final String texte;
  final TextEditingController controller;
  final bool isPassword;

  const InputComponent({super.key,
    required this.texte,
    required this.controller,
    required this.isPassword});


  @override
  Widget build(BuildContext context) {
    if(isPassword){
      final c = Get.find<Controller>();
      return Obx(() =>TextField(
        controller: controller,
        obscureText:c.obscureText.value,
        decoration: InputDecoration(
            hintText: 'Password',
            border: OutlineInputBorder(),
            suffixIcon: IconButton(
                icon: Icon(
                  c.obscureText.value ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: (){
                  c.basculerPassword();
                }
            )
        ),
      )
      );
    }
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: 'Name',
        border: OutlineInputBorder(),
      ),
    );
  }
}