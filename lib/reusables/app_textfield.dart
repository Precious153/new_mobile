import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';


class AppTextField extends StatefulWidget {
  AppTextField({
    super.key,
    required this.controller, required this.hintText, this.keyboardType,this.obscureText = false,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {

  bool _obscure = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _obscure = widget.hintText.toLowerCase().contains("password");
  }

  @override
  Widget build(BuildContext context) {
    final isPasswordField = widget.hintText.toLowerCase().contains("password");
    return TextFormField(
      keyboardType: widget.keyboardType,
      controller: widget.controller,
      obscureText: isPasswordField? _obscure: false,
      cursorColor: Colors.black,
      obscuringCharacter: "*",
      style:TextStyle(
          fontSize: 14.spMin,
          color: Colors.black
      ),
      decoration: InputDecoration(
        hintText: widget.hintText,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        hintStyle: TextStyle(
            fontSize: 14.spMin,
            color: Colors.grey
        ),
        suffixIcon: isPasswordField ?
        GestureDetector(
            onTap: (){
              setState(() {
                _obscure =!_obscure;
              });
            },
            child: Icon(_obscure?Icons.visibility_off:Icons.visibility, color: Colors.grey,)) : null,
        border: OutlineInputBorder(
          borderSide: BorderSide( color: AppColors.kB5B5B5),
          borderRadius: BorderRadius.circular(12.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textblack),
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}

