import 'package:flutter/material.dart';
import 'package:new_mobile/theme/app_colors.dart';

class LaptopCard extends StatelessWidget {
  const LaptopCard({
    super.key,
    required this.brand,
    required this.price,
    required this.model,

  });
  final String brand;
  final String price;
  final String model;


  @override
  Widget build(BuildContext context) {
    return Container(width: 74, height: 128,decoration: BoxDecoration(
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
          Center(child: Image.asset("assets/images/laptop.png", width: 64, height: 48,)),
          SizedBox(height: 8,),
          Text(brand, style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: AppColors.textblack),),
          SizedBox(height: 6,),
          Text(price, style: TextStyle(fontFamily: 'Mulish-Bold',fontWeight: FontWeight.bold, fontSize: 8, color: AppColors.textblack),),
          SizedBox(height: 6),
          Text(model, style: TextStyle(fontFamily: 'Mulish-Regular', fontSize: 6, color: AppColors.textblack),)],),
    ),);
  }
}
