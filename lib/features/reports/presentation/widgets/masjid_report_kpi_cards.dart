import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';

class MasjidReportKpiCards extends StatelessWidget {
  const MasjidReportKpiCards({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 900
            ? 4
            : (constraints.maxWidth > 550 ? 2 : 1);

        final items = [
          _KpiItem('Total Masjids', '1,248', '+12%', true, AppAssets.masjid, Icons.mosque_rounded),
          _KpiItem('Active Masjid', '1,240', '-08%', false, AppAssets.activeIcon, Icons.check_circle_outline_rounded),
          _KpiItem('Clocks Installed', '1,220', '+12%', true, AppAssets.totalMasjid, Icons.access_time_filled_rounded),
          _KpiItem('Locations Covered', '28', '+12%', true, AppAssets.location, Icons.location_on_rounded),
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
              mainAxisExtent: 68,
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
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
              color: const Color(0xFFEFF6FF),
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
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  item.value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: item.isPositive ? AppColors.successBg : AppColors.errorBg,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              item.change,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                color: item.isPositive ? AppColors.successText : AppColors.errorText,
              ),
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

  _KpiItem(this.title, this.value, this.change, this.isPositive, this.assetPath, this.fallbackIcon);
}
