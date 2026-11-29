import 'dart:io';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class ImagePickerBox extends StatelessWidget {
  final String? imagePath;
  final VoidCallback onTap;

  const ImagePickerBox({
    super.key,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(width: 2, color: AppColors.gold),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: imagePath == null
              ? const Icon(
            Icons.add_photo_alternate_outlined,
            size: 40,
            color: AppColors.gold,
          )
              : Image.file(File(imagePath!), fit: BoxFit.cover),
        ),
      ),
    );
  }
}