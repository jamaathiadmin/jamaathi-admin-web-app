import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';

class Header extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onLogout;

  const Header({
    super.key,
    this.title,
    this.subtitle,
    this.onSearchChanged,
    this.onMenuPressed,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: Color(0xFFF1F5F9), width: 1),
        ),
      ),
      child: Row(
        children: [
          if (onMenuPressed != null) ...[
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.menu, size: 20),
              onPressed: onMenuPressed,
            ),
            const SizedBox(width: 10),
          ],
          if (title != null && title!.isNotEmpty)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title!,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 1),
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            )
          else
            const Spacer(),

          const SizedBox(width: 8),

          // Responsive Search Input Box
          Container(
            width: isMobile ? 120 : 180,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              onChanged: onSearchChanged,
              style: const TextStyle(fontSize: 11),
              decoration: InputDecoration(
                hintText: isMobile ? 'Search...' : 'Search anything...',
                hintStyle: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 6),
                border: InputBorder.none,
                prefixIcon: UnconstrainedBox(
                  child: SvgPicture.asset(
                    AppAssets.search,
                    width: 13,
                    height: 13,
                    colorFilter: const ColorFilter.mode(
                      AppColors.textSecondary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Notification Bell
          Stack(
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: SvgPicture.asset(
                  AppAssets.notification,
                  width: 16,
                  height: 16,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notifications panel')),
                  );
                },
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),

          // User Avatar
          PopupMenuButton<String>(
            onSelected: (val) {
              if (val == 'logout' && onLogout != null) {
                onLogout!();
              }
            },
            offset: const Offset(0, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline, size: 16),
                    SizedBox(width: 8),
                    Text('Admin Profile', style: TextStyle(fontSize: 11)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 16, color: AppColors.error),
                    SizedBox(width: 8),
                    Text('Log Out', style: TextStyle(fontSize: 11, color: AppColors.error)),
                  ],
                ),
              ),
            ],
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 15,
                  backgroundColor: AppColors.primaryLight,
                  child: Icon(Icons.person, color: AppColors.primary, size: 15),
                ),
                const SizedBox(width: 3),
                SvgPicture.asset(
                  AppAssets.chevronDown,
                  width: 9,
                  height: 9,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
