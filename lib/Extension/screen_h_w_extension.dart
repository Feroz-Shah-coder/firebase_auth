import 'package:firebase/main.dart';
import 'package:flutter/cupertino.dart';

extension ScreenHWExttension on BuildContext{
  double get height{
    return MediaQuery.of(this).size.height;
  }
  double get width{
    return MediaQuery.of(this).size.width;
  }
}