import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class PreviewLine extends StatelessWidget {
  final String text;
  final String placeholder;

  const  PreviewLine({
    super.key,
    required this.text,
    required this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = text.trim().isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isEmpty ? placeholder : text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 16,
            color: isEmpty ? AppColors.gold.withOpacity(0.6) : AppColors.gold,
          ),
        ),
         SizedBox(height: 4),
         Divider(height: 1, thickness: 1, color: AppColors.gold),
      ],
    );
  }
}
