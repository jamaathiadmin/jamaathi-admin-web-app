import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final normalized = status.trim().toLowerCase();

    Color bg = AppColors.infoBg;
    Color fg = AppColors.infoText;

    if (normalized == 'active' ||
        normalized == 'online' ||
        normalized == 'installed' ||
        normalized == 'completed' ||
        normalized == 'interested') {
      bg = AppColors.tealBg;
      fg = AppColors.tealText;
    } else if (normalized == 'success' || normalized == 'approved') {
      bg = AppColors.successBg;
      fg = AppColors.successText;
    } else if (normalized == 'inactive' ||
        normalized == 'offline' ||
        normalized == 'overdue' ||
        normalized == 'not-interested' ||
        normalized == 'not installed' ||
        normalized == 'cancelled') {
      bg = AppColors.errorBg;
      fg = AppColors.errorText;
    } else if (normalized == 'pending' || normalized == 'warning') {
      bg = AppColors.warningBg;
      fg = AppColors.warningText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
        style: GoogleFonts.plusJakartaSans(
          color: fg,
          fontSize: 10.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
