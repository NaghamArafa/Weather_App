import 'package:flutter/material.dart';
import 'package:weather_app/core/extension/context_extention.dart';
import 'package:weather_app/core/theming/app_colors.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController controller;
  const SearchWidget({super.key,
    required this.controller,});


   @override
  Widget build(BuildContext context) {
    return  Expanded(
        flex: 3,
        child: TextFormField(
      controller: controller,
       style: const TextStyle(
        color: AppColors.white,
        fontSize: 14,
      ),
      decoration: InputDecoration(
        hintText: context.l10n.enterCityName,
        hintStyle:   TextStyle(
          color: AppColors.white,
        ),

        filled: false,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        suffixIcon:   Icon(
            Icons.search,
            color: AppColors.greyDark,
          ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: AppColors.white,
            width: 1.5,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: const BorderSide(
            color: AppColors.white,
            width: 2,
          ),
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: AppColors.white,
            width: 1.5,
          ),
        ),
      ),
        ));
  }
}
