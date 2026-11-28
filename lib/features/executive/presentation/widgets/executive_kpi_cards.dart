import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';

class ExecutiveKpiCards extends StatelessWidget {
  const ExecutiveKpiCards({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 900
            ? 4
            : (constraints.maxWidth > 550 ? 2 : 1);

        final items = [
          _KpiItem(
            title: 'Total Executives',
            value: '32',
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.executive,
            fallbackIcon: Icons.people_alt_outlined,
          ),
          _KpiItem(
            title: 'Active',
            value: '26',
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.activeIcon,
            fallbackIcon: Icons.check_circle_outline_rounded,
          ),
          _KpiItem(
            title: 'Inactive',
            value: '06',
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.inactiveIcon,
            fallbackIcon: Icons.pause_circle_outline_rounded,
          ),
          _KpiItem(
            title: 'Pending Follow-ups',
            value: '47',
            change: '-66%',
            isPositive: false,
            assetPath: AppAssets.digitalClock,
            fallbackIcon: Icons.access_time_rounded,
          ),
        ];

        if (crossAxisCount == 4) {
          return Row(
            children: items
                .map((item) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _buildCard(item),
                      ),
                    ))
                .toList(),
          );
        } else {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisExtent: 76,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) => _buildCard(items[index]),
          );
        }
      },
    );
  }

  Widget _buildCard(_KpiItem item) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: UnconstrainedBox(
              child: SvgPicture.asset(
                item.assetPath,
                width: 18,
                height: 18,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
                placeholderBuilder: (context) => Icon(
                  item.fallbackIcon,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.value,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item.isPositive
                            ? AppColors.successLight
                            : AppColors.errorLight,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.change,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: item.isPositive
                              ? AppColors.success
                              : AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiItem {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final String assetPath;
  final IconData fallbackIcon;

  _KpiItem({
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.assetPath,
    required this.fallbackIcon,
  });
}
