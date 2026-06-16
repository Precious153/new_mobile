import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:new_mobile/tiles/k_text.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            LolTile(
              height: 100,
              width: 100,
              name: 'Gam', backgroundColor: AppColors.primary,),
            SizedBox(height: 8.h,),
            LolTile(
              height: 40,
              width: 100,
              name: 'LOP', backgroundColor: Colors.red,),
            Row(
              children: [
                KText(inputText: 'lol', size: 24.spMin,),
                KText(inputText: 'yemi,',textColor: Colors.red,),
                KText(inputText: 'lola,',),
              ],
            ),
            SizedBox(height: 20.h),
            
          ],
        ),
      ),
    );
  }
}

