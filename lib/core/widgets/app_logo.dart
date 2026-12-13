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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.06),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Image.asset(
            AppAssets.logo,
            height: (height * 1.2).clamp(26.0, 36.0),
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
    final fontSize = (height * 0.6).clamp(16.0, 36.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'JAMAATH',
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w900,
                  color: AppColors.primary,
                  letterSpacing: 0.8,
                  fontFamily: 'PlusJakartaSans',
                ),
              ),
              TextSpan(
                text: 'i',
                style: TextStyle(
                  fontSize: fontSize,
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
