import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Controller extends GetxController{
  final nameController = TextEditingController();
  final passwordController = TextEditingController();

   var name = ''.obs;
   var password = ''.obs;

   var obscureText= true.obs;

   void basculerPassword(){
     obscureText.value = !obscureText.value;
   }

  void valider(){
    name.value = nameController.text;
    password.value = passwordController.text;

  }
}