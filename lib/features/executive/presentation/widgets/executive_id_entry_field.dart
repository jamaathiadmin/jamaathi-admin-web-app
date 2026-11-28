import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ExecutiveIdEntryField extends StatefulWidget {
  final ValueChanged<String> onSubmitted;

  const ExecutiveIdEntryField({
    super.key,
    required this.onSubmitted,
  });

  @override
  State<ExecutiveIdEntryField> createState() => _ExecutiveIdEntryFieldState();
}

class _ExecutiveIdEntryFieldState extends State<ExecutiveIdEntryField> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _ctrl.text.trim();
    if (text.isNotEmpty) {
      widget.onSubmitted(text);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an Executive ID')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primary, width: 1.2),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              onSubmitted: (_) => _submit(),
              style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                hintText: 'Enter Masjid ID',
                hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 11),
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          InkWell(
            onTap: _submit,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(5),
              bottomRight: Radius.circular(5),
            ),
            child: Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(5),
                  bottomRight: Radius.circular(5),
                ),
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
