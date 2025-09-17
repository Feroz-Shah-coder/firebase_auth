
import 'package:firebase/MVVM/UI/splash_screen.dart';
import 'package:firebase/main.dart';
import 'package:flutter/widgets.dart';

import '../MVVM/UI/sign_up_view.dart';

class Routes{
  static Map<String , Widget Function(BuildContext)> routes = {
    SplashScreen.id : (context) => SplashScreen(),
    SignUpView.id: (context) => SignUpView(),
  };
}