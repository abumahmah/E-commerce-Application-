import 'package:e_commerce_app/utils/constants/colours.dart';
import 'package:e_commerce_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class AppSocialButton extends StatelessWidget {
  const AppSocialButton({
    super.key,
    required this.imagePath,
    this.isDarkMode = false,
    this.tintInDarkMode = false,
    required this.onPressed,
  });

  final String imagePath;
  final bool isDarkMode;
  final bool tintInDarkMode;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColours.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: ColorFiltered(
          colorFilter: isDarkMode && tintInDarkMode
              ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
              : const ColorFilter.mode(Colors.transparent, BlendMode.dst),
          child: Image.asset(
            imagePath,
            width: AppSizes.iconMd,
            height: AppSizes.iconMd,
          ),
        ),
      ),
    );
  }
}