import 'dart:io';

import 'package:flutter/material.dart';
import 'package:new_mobile/theme/app_colors.dart';

class AppImagePicker extends StatelessWidget {
  final VoidCallback onTap;
  final File? image;

  const AppImagePicker({
    super.key,
    required this.onTap,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.kB5B5B5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: image == null
            ? const Center(
          child: Icon(Icons.add_a_photo_outlined),
        )
            : ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.file(
            image!,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}