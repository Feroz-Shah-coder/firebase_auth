

import 'dart:async';
import 'package:flutter/material.dart';
import '../UI/login_veiw/login.dart';

class SplashService {
  void isLogin(BuildContext context){
    Timer(
         Duration(seconds: 3),
        () {
           Navigator.pushReplacement(context, 
               MaterialPageRoute(builder: (context) => AuthScreen()),
           );
        },
    );
  }
}