import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/dashboard_metrics.dart';

class KpiCards extends StatelessWidget {
  final DashboardMetrics metrics;

  const KpiCards({
    super.key,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 900
            ? 4
            : (constraints.maxWidth > 550 ? 2 : 1);

        final items = [
          _KpiData(
            title: 'Total Masjids',
            value: _format(metrics.totalMasjids),
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.masjid,
            fallbackIcon: Icons.mosque_rounded,
          ),
          _KpiData(
            title: 'Total Executives',
            value: _format(metrics.totalExecutives),
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.executive,
            fallbackIcon: Icons.people_rounded,
          ),
          _KpiData(
            title: 'Total Masjid Clock',
            value: _format(metrics.totalMasjidClocks),
            change: '+12%',
            isPositive: true,
            assetPath: AppAssets.digitalClock,
            fallbackIcon: Icons.access_time_filled_rounded,
          ),
          _KpiData(
            title: 'Total Home Clock',
            value: _format(metrics.totalHomeClocks),
            change: '-08%',
            isPositive: false,
            assetPath: AppAssets.home,
            fallbackIcon: Icons.home_rounded,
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

  Widget _buildCard(_KpiData item) {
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
          // Left 36x36px Icon Box (Color(0xFFEFF6FF), borderRadius: 8px)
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

          // Title (11.5px), Value (18px bold)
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

          // Right Trend Badge (+12% / -08%)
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

  String _format(int num) {
    if (num >= 1000) {
      final w = num ~/ 1000;
      final r = num % 1000;
      return '$w,${r.toString().padLeft(3, '0')}';
    }
    return num.toString();
  }
}

class _KpiData {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final String assetPath;
  final IconData fallbackIcon;

  _KpiData({
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.assetPath,
    required this.fallbackIcon,
  });
}
