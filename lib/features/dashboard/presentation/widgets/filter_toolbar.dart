import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/searchable_filter_dialog.dart';
import '../../../executive/presentation/widgets/executive_id_entry_field.dart';

class FilterToolbar extends StatelessWidget {
  final String selectedDateRange;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;
  final bool isFilterActive;
  final ValueChanged<String>? onDateRangeChanged;
  final ValueChanged<String>? onCountryChanged;
  final ValueChanged<String>? onStateChanged;
  final ValueChanged<String>? onDistrictChanged;
  final ValueChanged<String>? onAreaChanged;
  final ValueChanged<String>? onStatusChanged;
  final VoidCallback? onResetPressed;
  final ValueChanged<String>? onExecutiveIdSubmitted;
  final VoidCallback onAddExecutivePressed;

  // Backward compatibility constructor fields
  final String? selectedLocation;

  const FilterToolbar({
    super.key,
    this.selectedDateRange = 'Dec 24 - Dec 31',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
    this.isFilterActive = false,
    this.onDateRangeChanged,
    this.onCountryChanged,
    this.onStateChanged,
    this.onDistrictChanged,
    this.onAreaChanged,
    this.onStatusChanged,
    this.onResetPressed,
    this.onExecutiveIdSubmitted,
    required this.onAddExecutivePressed,
    this.selectedLocation,
    ValueChanged<String>? onLocationChanged,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    final dateRanges = [
      'Dec 24 - Dec 31',
      'Today',
      'Yesterday',
      'Last 7 Days',
      'This Month',
      'Custom Range',
    ];

    final countries = [
      'All Country',
      'India',
      'Saudi Arabia',
      'UAE',
      'Kuwait',
      'Qatar',
      'Oman',
    ];

    final statesList = [
      'All State',
      'Tamil Nadu',
      'Kerala',
      'Karnataka',
      'Maharashtra',
      'Telangana',
    ];

    final districts = [
      'All District',
      'Chennai',
      'Madurai',
      'Coimbatore',
      'Trichy',
      'Salem',
    ];

    final areas = [
      'All Area',
      'Anna Nagar',
      'Royapettah',
      'T. Nagar',
      'Mylapore',
      'Velachery',
    ];

    final statuses = [
      'All Status',
      'Active',
      'Inactive',
      'In Hand',
      'Sold',
      'Maintenance',
      'Online',
      'Offline',
    ];

    final currentArea = selectedArea != 'All Area'
        ? selectedArea
        : (selectedLocation != null && selectedLocation != 'All Locations'
            ? selectedLocation!
            : 'All Area');

    final filterRow = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Date Range Filter Pill
          _buildPill(
            context: context,
            title: 'Date Range',
            selectedValue: selectedDateRange,
            options: dateRanges,
            onSelected: (val) {
              if (onDateRangeChanged != null) onDateRangeChanged!(val);
            },
            iconAsset: AppAssets.calendar,
            fallbackIcon: Icons.calendar_today_outlined,
          ),
          const SizedBox(width: 8),

          // 2. Country Filter Pill
          _buildPill(
            context: context,
            title: 'Country',
            selectedValue: selectedCountry,
            options: countries,
            onSelected: (val) {
              if (onCountryChanged != null) onCountryChanged!(val);
            },
            fallbackIcon: Icons.public_outlined,
          ),
          const SizedBox(width: 8),

          // 3. State Filter Pill
          _buildPill(
            context: context,
            title: 'State',
            selectedValue: selectedState,
            options: statesList,
            onSelected: (val) {
              if (onStateChanged != null) onStateChanged!(val);
            },
            fallbackIcon: Icons.map_outlined,
          ),
          const SizedBox(width: 8),

          // 4. District Filter Pill
          _buildPill(
            context: context,
            title: 'District',
            selectedValue: selectedDistrict,
            options: districts,
            onSelected: (val) {
              if (onDistrictChanged != null) onDistrictChanged!(val);
            },
            fallbackIcon: Icons.location_city_outlined,
          ),
          const SizedBox(width: 8),

          // 5. Area Filter Pill
          _buildPill(
            context: context,
            title: 'Area',
            selectedValue: currentArea,
            options: areas,
            onSelected: (val) {
              if (onAreaChanged != null) {
                onAreaChanged!(val);
              }
            },
            fallbackIcon: Icons.place_outlined,
          ),
          const SizedBox(width: 8),

          // 6. Status Filter Pill
          _buildPill(
            context: context,
            title: 'Status',
            selectedValue: selectedStatus,
            options: statuses,
            onSelected: (val) {
              if (onStatusChanged != null) onStatusChanged!(val);
            },
            fallbackIcon: Icons.sell_outlined,
          ),

          // 🔄 Dynamic RESET Button (Appears when any filter is active)
          if (isFilterActive ||
              selectedDateRange != 'Dec 24 - Dec 31' ||
              selectedCountry != 'All Country' ||
              selectedState != 'All State' ||
              selectedDistrict != 'All District' ||
              currentArea != 'All Area' ||
              selectedStatus != 'All Status') ...[
            const SizedBox(width: 8),
            SizedBox(
              height: 34,
              child: TextButton.icon(
                onPressed: onResetPressed,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.errorText,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                    side: const BorderSide(color: AppColors.errorBg, width: 1),
                  ),
                  backgroundColor: AppColors.errorBg,
                ),
                icon: const Icon(Icons.refresh_rounded, size: 14),
                label: const Text(
                  'RESET',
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
          filterRow,
          const SizedBox(height: 10),
          actionWidget,
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: filterRow),
        const SizedBox(width: 12),
        actionWidget,
      ],
    );
  }

  Widget _buildPill({
    required BuildContext context,
    required String title,
    required String selectedValue,
    required List<String> options,
    required ValueChanged<String> onSelected,
    String? iconAsset,
    IconData? fallbackIcon,
  }) {
    final isDefault = selectedValue == options.first;

    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: isDefault ? AppColors.surface : AppColors.primaryLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isDefault ? AppColors.border : AppColors.primary,
          width: isDefault ? 1 : 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final result = await SearchableFilterDialog.show(
              context: context,
              title: title,
              options: options,
              selectedOption: selectedValue,
            );
            if (result != null) {
              onSelected(result);
            }
          },
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (iconAsset != null) ...[
                  SvgPicture.asset(
                    iconAsset,
                    width: 14,
                    height: 14,
                    colorFilter: ColorFilter.mode(
                      isDefault ? AppColors.textSecondary : AppColors.primary,
                      BlendMode.srcIn,
                    ),
                    placeholderBuilder: (context) => Icon(
                      fallbackIcon ?? Icons.filter_alt_outlined,
                      size: 14,
                      color: isDefault ? AppColors.textSecondary : AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  selectedValue,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isDefault ? FontWeight.w500 : FontWeight.bold,
                    color: isDefault ? AppColors.textPrimary : AppColors.primary,
                  ),
                ),
                const SizedBox(width: 6),
                SvgPicture.asset(
                  AppAssets.chevronDown,
                  width: 12,
                  height: 12,
                  colorFilter: ColorFilter.mode(
                    isDefault ? AppColors.textSecondary : AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
