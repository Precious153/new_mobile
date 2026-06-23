
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

class KText extends StatelessWidget {
  const KText({
    super.key,  required this.inputText, this.size,  this.textColor, this.weight,
  });

  final String inputText;
  final double? size;
  final Color? textColor;
  final FontWeight? weight;

  @override
  Widget build(BuildContext context) {
    return Text(
      inputText,
      style: TextStyle(
        fontSize: size ?? 14.spMin ,
        color: textColor ?? AppColors.kB5B5B5,
        fontWeight: weight?? FontWeight.w400,
      ),
    );
  }
}

class LolTile extends StatelessWidget {
  const LolTile({
    super.key, required this.name, required this.backgroundColor, required this.height, required this.width,
  });

  final String name;
  final double height;
  final double width;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height.h,
      width: width.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: backgroundColor,
      ),
      child:  Center(child: KText(inputText: name, size: 24.spMin,)),
    );
  }
}


SizedBox h( double height) {
  return SizedBox(height: height.h);
}
SizedBox w( double width) {
  return SizedBox(width: width);
}

