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
    final isActive = normalized == 'active' ||
        normalized == 'online' ||
        normalized == 'completed' ||
        normalized == 'installed' ||
        normalized == 'interested';
    final isInactive = normalized == 'inactive' ||
        normalized == 'offline' ||
        normalized == 'overdue' ||
        normalized == 'not-interested' ||
        normalized == 'not installed';

    Color bg;
    Color border;
    Color fg;

    if (isActive) {
      bg = const Color(0x1427AE60);
      border = const Color(0xFF27AE60);
      fg = const Color(0xFF27AE60);
    } else if (isInactive) {
      bg = const Color(0x14FF383C);
      border = const Color(0xFFFF383C);
      fg = const Color(0xFFFF383C);
    } else {
      bg = const Color(0x142563EB);
      border = const Color(0xFF2563EB);
      fg = const Color(0xFF2563EB);
    }

    return Container(
      width: 92,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        status,
        style: GoogleFonts.inter(
          color: fg,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
