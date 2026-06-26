import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/reusables/app_button.dart';
import 'package:new_mobile/reusables/app_textfield.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:new_mobile/reusables/k_text.dart';
import 'package:new_mobile/dashboard.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _firstName = TextEditingController();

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
              KText(inputText: 'Register',textColor: AppColors.primary,size: 24.spMin,),
              h(8),
              KText(inputText: 'Enter your details',textColor: Colors.grey,size: 14.spMin,),
              h(24),
              AppTextField(controller: _userName, hintText: 'Username',keyboardType: TextInputType.text,),
              SizedBox(height: 20,),
              AppTextField(controller: _emailController, hintText: 'email',keyboardType: TextInputType.emailAddress,),
              SizedBox(height: 20,),
              AppTextField(controller: _lastName, hintText: 'Last Name',keyboardType: TextInputType.text,),
              SizedBox(height: 20,),
              AppTextField(controller: _firstName, hintText: 'First Name',keyboardType: TextInputType.text,),
              SizedBox(height: 20,),
              AppTextField(controller: _password, hintText: 'Password',keyboardType: TextInputType.text,),
              h(20),
              AppButton(
                title: "Sign Up",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Dashboard(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}




