import 'package:flutter/material.dart';
import 'package:weather_app/core/theming/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const ButtonWidget({
    super.key,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return
      Expanded(
          flex: 1,
          child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
         backgroundColor: AppColors.backgroundDark,
        foregroundColor: AppColors.white,
        disabledBackgroundColor: AppColors.grey,
        disabledForegroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: AppColors.white,
        ),
      ),
    ));
  }
}