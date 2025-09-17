
import 'package:firebase/Extension/screen_h_w_extension.dart';
import 'package:firebase/Utiles/utiles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../Widgets/button.dart';
import '../Widgets/text_form_field.dart';


class SignUpView extends StatefulWidget {
  static const String id = 'signupScreen';
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {

  bool loading = false;
  final _key = GlobalKey<FormState>();
  final emailController  = TextEditingController();
  final passwordController  = TextEditingController();
  final passwordRenterController  = TextEditingController();
  FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordRenterController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return WillPopScope(
      onWillPop: () async{
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Center(
            child: Text('Sign Up'),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Form(
                key: _key,
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 15.sp),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomFormField(
                        controller: emailController,
                        hintText: 'Email / Phone',
                        validator: (value){
                          if(value!.isEmpty){
                            return 'Type email , phone';
                          }else{
                            return null;
                          }
                        },
                      ),
                      SizedBox(height: height * 0.02 ,),
                      CustomFormField(
                        obSecureText: true,
                        controller: passwordController,
                        hintText: 'Password',
                        validator: (value){
                          if(value!.isEmpty){
                            return 'Type email , phone';
                          }else{
                            return null;
                          }
                        },
                      ),
                      SizedBox(height: height * 0.02 ,),

                      SizedBox(height: height * 0.03 ,),
                      CustomButton(
                        loading: loading,
                          tittle: 'Sign Up',
                          onTap: (){
                            if(_key.currentState!.validate()){
                              setState(() {
                                loading = true;
                              });
                              _auth.createUserWithEmailAndPassword(
                                  email: emailController.text.toString(),
                                  password: passwordController.text.toString()).then((value){
                                    setState(() {
                                      loading = false;
                                    });
                              }).catchError((error){
                                setState(() {
                                  loading = false;
                                });
                                Utils().toastMessege(error.toString());
                              });
                            }
                          }
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
