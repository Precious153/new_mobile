import 'package:flutter/material.dart';
import 'package:new_mobile/theme/app_colors.dart';

class GLaptopCard extends StatelessWidget {
  const GLaptopCard({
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
    return Container(
      width: 135,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xffACACAC),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 2,
            spreadRadius: 0.2,
            offset: const Offset(1, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 9,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 3.0,
                      right: 1.0,
                    ),
                    child: Image.asset(
                      "assets/images/pc.png",
                      width: 116,
                      height: 67,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  brand,
                  style: TextStyle(
                    fontFamily: 'Mulish-Regular',
                    fontSize: 8,
                    color: AppColors.textblack,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: TextStyle(
                    fontFamily: 'Mulish-Bold',
                    fontWeight: FontWeight.bold,
                    fontSize: 8,
                    color: AppColors.textblack,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  model,
                  style: TextStyle(
                    fontFamily: 'Mulish-Regular',
                    fontSize: 6,
                    color: AppColors.textblack,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 13,
            right: 13,
            child: Image.asset(
              "assets/images/dots.png",
              width: 14,
              height: 4,
            ),
          ),
        ],
      ),
    );
  }
}
