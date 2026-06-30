import 'dart:ffi';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/reusables/app_button.dart';
import 'package:new_mobile/reusables/app_textfield.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:new_mobile/reusables/k_text.dart';
import 'package:new_mobile/dashboard.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  Future<void> signUp() async {
    if (_emailController.text.trim().isEmpty ||
        _password.text.isEmpty ||
        _firstName.text.trim().isEmpty ||
        _lastName.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }
    if (!isStrongPassword(_password.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password must contain at least 8 characters, '
                'one uppercase letter, one lowercase letter, '
                'one number and one special character.',
          ),
        ),
      );
      return;
    }

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _password.text,
      );
      final user = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
        'firstName': _firstName.text.trim(),
        'lastName': _lastName.text.trim(),
      });

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const Splash(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message = '';

      switch (e.code) {
        case 'email-already-in-use':
          message = 'This email is already registered.';
          break;
        case 'weak-password':
          message = 'Password must be at least 6 characters.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email.';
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
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _firstName = TextEditingController();
  bool isStrongPassword(String password) {
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>\/?]).{8,}$',
    );

    return passwordRegex.hasMatch(password);
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KText(inputText: 'Register',textColor: AppColors.primary,size: 24.spMin,),
                h(8),
                KText(inputText: 'Enter your details',textColor: Colors.grey,size: 14.spMin,),
                h(24),
                SizedBox(height: 20,),
                AppTextField(controller: _emailController, hintText: 'email',keyboardType: TextInputType.emailAddress,),
                SizedBox(height: 20,),
                AppTextField(controller: _lastName, hintText: 'Last Name',keyboardType: TextInputType.text,),
                SizedBox(height: 20,),
                AppTextField(controller: _firstName, hintText: 'First Name',keyboardType: TextInputType.text,),
                SizedBox(height: 20,),
                AppTextField(controller: _password, hintText: 'Password',keyboardType: TextInputType.visiblePassword, obscureText: true),
                h(20),
                AppButton(
                  title: "Sign Up",
                  onPressed: signUp,
                ),
                KText(
                  inputText:
                  '8+ characters • Uppercase • Lowercase • Number • Symbol',
                  textColor: Colors.grey,
                  size: 12.spMin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




