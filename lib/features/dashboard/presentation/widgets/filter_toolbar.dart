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

  const FilterToolbar({
    super.key,
    required this.selectedLocation,
    required this.selectedStatus,
    required this.onLocationChanged,
    required this.onStatusChanged,
    this.onExecutiveIdSubmitted,
    required this.onAddExecutivePressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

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

    final filterRow = Row(
      mainAxisSize: MainAxisSize.min,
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
        const SizedBox(width: 8),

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
        const SizedBox(width: 8),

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
    );

    final actionWidget = onExecutiveIdSubmitted != null
        ? ExecutiveIdEntryField(onSubmitted: onExecutiveIdSubmitted!)
        : ExecutiveIdEntryField(
            onSubmitted: (_) => onAddExecutivePressed(),
          );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: filterRow,
          ),
          const SizedBox(height: 10),
          actionWidget,
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        filterRow,
        actionWidget,
      ],
    );
  }
}
