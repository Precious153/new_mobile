import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/reusables/app_button.dart';
import 'package:new_mobile/reusables/app_textfield.dart';
import 'package:new_mobile/sign_uo.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:new_mobile/reusables/k_text.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KText(inputText: 'Login',textColor: AppColors.primary,size: 24.spMin,),
              h(8),
              KText(inputText: 'Enter your details',textColor: Colors.grey,size: 14.spMin,),
              h(24),
              AppTextField(controller: _usernameController, hintText: 'email',keyboardType: TextInputType.emailAddress,),
              SizedBox(height: 20,),
              AppTextField(controller: _password, hintText: 'Password',keyboardType: TextInputType.text,),
              h(20),
              AppButton( title: "Login",),
              h(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KText(inputText: "Don't have an account?? ",),
                  InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUp()));
                      },
                      child: KText(inputText: 'sign up',textColor: AppColors.primary,)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}




