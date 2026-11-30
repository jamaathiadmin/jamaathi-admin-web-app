import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final normalized = status.trim().toLowerCase();

    Color bg;
    Color border;
    Color fg;

    if (normalized == 'partially dispatched' ||
        normalized == 'partially-dispatched' ||
        normalized == 'inactive' ||
        normalized == 'offline' ||
        normalized == 'overdue' ||
        normalized == 'not-interested' ||
        normalized == 'not installed' ||
        normalized == 'cancelled') {
      bg = const Color(0xFFFEF2F2);
      border = const Color(0xFFF87171);
      fg = const Color(0xFFEF4444);
    } else if (normalized == 'dispatched' ||
        normalized == 'active' ||
        normalized == 'online' ||
        normalized == 'installed' ||
        normalized == 'completed' ||
        normalized == 'interested' ||
        normalized == 'success' ||
        normalized == 'approved') {
      bg = const Color(0xFFF0FDF4);
      border = const Color(0xFF4ADE80);
      fg = const Color(0xFF16A34A);
    } else if (normalized == 'pending' || normalized == 'warning') {
      bg = const Color(0xFFFFFBEB);
      border = const Color(0xFFFCD34D);
      fg = const Color(0xFFD97706);
    } else {
      bg = const Color(0xFFEFF6FF);
      border = const Color(0xFF60A5FA);
      fg = const Color(0xFF2563EB);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        status,
        style: GoogleFonts.plusJakartaSans(
          color: fg,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
