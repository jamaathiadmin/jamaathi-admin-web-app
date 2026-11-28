import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.border,
      highlightColor: AppColors.background,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  static Widget cardPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerLoading(width: 140, height: 16),
          SizedBox(height: 16),
          ShimmerLoading(width: double.infinity, height: 200),
        ],
      ),
    );
  }

  static Widget tablePlaceholder() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: List.generate(
          6,
          (index) => const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: ShimmerLoading(width: double.infinity, height: 40),
          ),
        ),
      ),
    );
  }

  static Widget kpiGridPlaceholder() {
    return Row(
      children: List.generate(
        4,
        (index) => const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: ShimmerLoading(width: double.infinity, height: 90, borderRadius: 10),
          ),
        ),
      ),
    );
  }

  static Widget filterBarPlaceholder() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: List.generate(
            4,
            (index) => const Padding(
              padding: EdgeInsets.only(right: 10),
              child: ShimmerLoading(width: 110, height: 34, borderRadius: 6),
            ),
          ),
        ),
        Row(
          children: const [
            ShimmerLoading(width: 120, height: 34, borderRadius: 6),
            SizedBox(width: 10),
            ShimmerLoading(width: 90, height: 34, borderRadius: 6),
          ],
        ),
      ],
    );
  }

  static Widget dashboardPlaceholder() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          filterBarPlaceholder(),
          const SizedBox(height: 20),
          kpiGridPlaceholder(),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(flex: 65, child: ShimmerLoading(width: double.infinity, height: 300, borderRadius: 10)),
              SizedBox(width: 16),
              Expanded(flex: 35, child: ShimmerLoading(width: double.infinity, height: 300, borderRadius: 10)),
            ],
          ),
          const SizedBox(height: 20),
          tablePlaceholder(),
        ],
      ),
    );
  }

  static Widget managementPagePlaceholder() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ShimmerLoading(width: 180, height: 24, borderRadius: 4),
          const SizedBox(height: 6),
          const ShimmerLoading(width: 320, height: 14, borderRadius: 4),
          const SizedBox(height: 16),
          filterBarPlaceholder(),
          const SizedBox(height: 20),
          kpiGridPlaceholder(),
          const SizedBox(height: 20),
          tablePlaceholder(),
        ],
      ),
    );
  }
}
