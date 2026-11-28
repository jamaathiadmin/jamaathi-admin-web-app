import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          color: value ? const Color(0xFFECFDF5) : Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: value ? AppColors.success : const Color(0xFFE2E8F0),
            width: 1.2,
          ),
        ),
        child: value
            ? const Center(
                child: Icon(
                  Icons.check_rounded,
                  size: 12,
                  color: AppColors.success,
                ),
              )
            : null,
      ),
    );
  }
}
