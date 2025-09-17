
import 'package:firebase/Extension/screen_h_w_extension.dart';
import 'package:flutter/material.dart';

import '../../../Constant/FontSize.dart';
import '../../Widgets/button.dart';
import '../../Widgets/text_form_field.dart';
import '../sign_up_view.dart';


class AuthScreen extends StatefulWidget{
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Center(
          child: Text('Login',
            style: TextStyle(
              color: Colors.black,
              fontSize: FontSizes.large,
            ),

          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomFormField(
                    obSecureText: false,
                    controller: emailController,
                    hintText: 'Enter the Email',
                    validator: (value){
                      if(value!.isEmpty){
                        return "Enter Email";
                      }else{
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: height * 0.03,),
                  CustomFormField(
                    obSecureText: true,
                    controller: passwordController,
                    hintText: 'Enter the password',
                    validator: (value){
                      if(value!.isEmpty){
                        return "Enter Password";
                      }else{
                        return null;
                      }
                    },
                  )
                ],
              ),
            ),
            SizedBox(height: height * 0.03,),
            CustomButton(
              onTap: () {
                if (_formKey.currentState!.validate());
              },
              tittle: 'Login',
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Dont hava account '),
                TextButton(
                  onPressed: (){
                    Navigator.pushNamed(context, SignUpView.id);
                  },
                  child: Text('Sign Up', style: TextStyle(color: Colors.white),),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
