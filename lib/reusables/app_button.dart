import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import 'k_text.dart';


class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.height,
    this.width,
    this.title,
    this.child,
    this.onPressed,
  });

  final double? height;
  final double? width;
  final String? title;
  final Widget? child;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        height: height ?? 60.h,
        width: width ?? double.maxFinite,
        decoration: BoxDecoration(
          color: AppColors.textblack,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: child ??
            Center(
              child: KText(
                inputText: title ?? '',
                size: 16.spMin,
                textColor: Colors.white,
              ),
            ),
      ),
    );
  }
}