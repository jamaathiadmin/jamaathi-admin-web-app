import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../executive/presentation/widgets/executive_id_entry_field.dart';

class FilterToolbar extends StatelessWidget {
  final String selectedLocation;
  final String selectedStatus;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String>? onExecutiveIdSubmitted;
  final VoidCallback onAddExecutivePressed;
  final VoidCallback? onExportPressed;

  const FilterToolbar({
    super.key,
    required this.selectedLocation,
    required this.selectedStatus,
    required this.onLocationChanged,
    required this.onStatusChanged,
    this.onExecutiveIdSubmitted,
    required this.onAddExecutivePressed,
    this.onExportPressed,
  });

  @override
  Widget build(BuildContext context) {
    final locations = [
      'All Locations',
      'Anna Nagar, Chennai',
      'Royapettah, Chennai',
      'Velachery, Chennai',
    ];

    final statuses = [
      'All Status',
      'Active',
      'Inactive',
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left Filters
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Date Range
            Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.calendar,
                    width: 14,
                    height: 14,
                    placeholderBuilder: (context) => const Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Dec 24 - Dec 31',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),

            // Location Dropdown
            Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.border),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: locations.contains(selectedLocation)
                      ? selectedLocation
                      : locations.first,
                  icon: Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: SvgPicture.asset(
                      AppAssets.chevronDown,
                      width: 12,
                      height: 12,
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (val) {
                    if (val != null) onLocationChanged(val);
                  },
                  items: locations.map((loc) {
                    return DropdownMenuItem(value: loc, child: Text(loc));
                  }).toList(),
                ),
              ),
            ),

            // Status Dropdown
            Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.border),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: statuses.contains(selectedStatus)
                      ? selectedStatus
                      : statuses.first,
                  icon: Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: SvgPicture.asset(
                      AppAssets.chevronDown,
                      width: 12,
                      height: 12,
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (val) {
                    if (val != null) onStatusChanged(val);
                  },
                  items: statuses.map((st) {
                    return DropdownMenuItem(value: st, child: Text(st));
                  }).toList(),
                ),
              ),
            ),
          ],
        ),

        // Right Action Buttons
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onExecutiveIdSubmitted != null)
              ExecutiveIdEntryField(onSubmitted: onExecutiveIdSubmitted!)
            else
              ExecutiveIdEntryField(
                onSubmitted: (_) => onAddExecutivePressed(),
              ),
            if (onExportPressed != null) ...[
              const SizedBox(width: 10),
              SizedBox(
                height: 34,
                child: OutlinedButton(
                  onPressed: onExportPressed,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'EXPORT',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
