
import 'package:exerciseapp/exercisetypes.dart';
import 'package:exerciseapp/landingpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashServices{

  void isLoggedin(BuildContext context){
    final auth=FirebaseAuth.instance;
    final user= auth.currentUser;

    if(user != null){
      Future.delayed(const Duration(seconds: 4),(){
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_)=> const ExercisesTypeList())
      );
    });
    }
    else{
      Future.delayed(const Duration(seconds: 4),(){
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_)=> const LandingPage())
      );
    });
    }

  
  }
}