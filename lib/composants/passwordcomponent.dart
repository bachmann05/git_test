import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/controller.dart';

class Passwordcomponent extends StatelessWidget{

  final String texte;
  final TextEditingController controller;

  const Passwordcomponent({super.key, required this.texte, required this.controller});
  @override
  Widget build(BuildContext context) {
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
}