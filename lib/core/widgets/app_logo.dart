import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_assets.dart';

class AppLogo extends StatelessWidget {
  final double height;
  final bool isForDarkBackground;

  const AppLogo({
    super.key,
    this.height = 30,
    this.isForDarkBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isForDarkBackground) {
      return Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Image.asset(
            AppAssets.logo,
            height: height > 0 ? height : 24,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => _buildLogoContent(),
          ),
        ),
      );
    }

    return Image.asset(
      AppAssets.logo,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => _buildLogoContent(),
    );
  }

  Widget _buildLogoContent() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'JAMAATH',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  letterSpacing: 0.8,
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              TextSpan(
                text: 'i',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.accentCyan,
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
