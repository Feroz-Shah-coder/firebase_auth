import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import '../../Constant/FontSize.dart';
import '../services/services.dart';

class SplashScreen extends StatefulWidget {
  static const String id = 'SplashScreen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashService splashService = SplashService();
  @override
void initState() {
    // TODO: implement initState
    super.initState();
    splashService.isLogin(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
                'Splash Screen',
                textStyle: TextStyle(
                  color: Colors.black,
                  fontSize:  FontSizes.large,
                )
            )
          ],

        ),
      ),
    );
  }
}
