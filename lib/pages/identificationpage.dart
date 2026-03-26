import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:td_design/composants/inputComponent.dart';
import 'package:td_design/composants/namecomponent.dart';
import 'package:td_design/composants/passwordcomponent.dart';

import '../composants/monbouton.dart';
import '../controllers/controller.dart';


class Identificationpage extends StatelessWidget{
  final controller = Get.put(Controller());



  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          title:  Text('Sample App',
            style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold
            ),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body:  SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsetsGeometry.all(20.0),
            child: Column(
              mainAxisAlignment:  MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Text('TutorialKart',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),),
                SizedBox(height: 20),
                Text("Sign in",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                InputComponent(
                  controller: controller.nameController,
                  texte: "Name",
                  isPassword: false,
                ),
                SizedBox(height: 20, width: 70),
                InputComponent(
                  controller: controller.passwordController, 
                  texte: 'Password',
                  isPassword: true,
                ),
                SizedBox(height: 20),
                Text("Forgot Password",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.maxFinite,
                  height: 50,
                  child: Monbouton(
                    texte: 'Login',
                    onPressed: () {
                      controller.valider();
                    },
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Does not have account?",
                      style: TextStyle(fontSize: 18,
                          color: Colors.black
                      ),
                    ),
                    SizedBox(width: 10),
                    Text("Sign in",
                      style: TextStyle(
                          fontSize: 22,
                          color:  Colors.blue
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        )

    );

  }

}