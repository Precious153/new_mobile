import 'package:flutter/material.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'dart:convert';

class SoldPCs extends StatelessWidget {
  const SoldPCs({
    super.key,
    required this.time,
    required this.price,
    required this.model,
    this.image,

  });
  final String time;
  final String price;
  final String model;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Container(width: 74, height: 140,decoration: BoxDecoration(
      color: Color(0xffFFFFFF),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: Color(0xffACACAC),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black,
          blurRadius: 2,
          spreadRadius: 0.2,
          offset: const Offset(1, 3),
        )
      ],), child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5,),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: image != null
              ? Image.memory(base64Decode(image!), width: 64, height: 48, fit: BoxFit.cover)
              : Image.asset("assets/images/laptop.png", width: 64, height: 48),),
          SizedBox(height: 8,),
          Text(time, style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: AppColors.textblack),),
          SizedBox(height: 6,),
          Text(price, style: TextStyle(fontFamily: 'Mulish-Bold',fontWeight: FontWeight.bold, fontSize: 8, color: AppColors.textblack),),
          SizedBox(height: 6),
          Text(model, style: TextStyle(fontFamily: 'Mulish-Regular', fontSize: 6, color: AppColors.textblack),)],),
    ),);
  }
}
