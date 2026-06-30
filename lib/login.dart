import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/reusables/app_button.dart';
import 'package:new_mobile/reusables/app_textfield.dart';
import 'package:new_mobile/sign_up.dart';
import 'package:new_mobile/loading_screen.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:new_mobile/reusables/k_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dashboard.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  Future<void> login() async {
    if (_emailController.text.trim().isEmpty ||
        _password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );
      return;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _password.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoadingScreen(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message = '';

      switch (e.code) {
        case 'user-not-found':
          message = 'No account found with this email.';
          break;
        case 'wrong-password':
        case 'invalid-credential':
          message = 'Incorrect email or password.';
          break;
        case 'invalid-email':
          message = 'Invalid email address.';
          break;
        default:
          message = e.message ?? 'Something went wrong.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  final TextEditingController _emailController = TextEditingController();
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
              AppTextField(controller: _emailController, hintText: 'email',keyboardType: TextInputType.emailAddress,),
              SizedBox(height: 20,),
              AppTextField(controller: _password, hintText: 'Password',keyboardType: TextInputType.visiblePassword,obscureText: true,),
              h(20),
              AppButton(
                title: "Login",
                onPressed: login,
              ),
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




