import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/app_logo.dart';

class Sidebar extends StatelessWidget {
  final String activePage;
  final ValueChanged<String> onPageSelected;
  final VoidCallback onLogout;
  final double width;

  const Sidebar({
    super.key,
    required this.activePage,
    required this.onPageSelected,
    required this.onLogout,
    this.width = 200.0,
  });

  @override
  Widget build(BuildContext context) {
    final isDigitalClockActive = activePage.contains('Clock') || activePage == 'Digital Clock' || activePage.contains('Assign');
    final isReportsActive = activePage.contains('Report') || activePage == 'Reports';

    return Container(
      width: width,
      color: const Color(0xFF2563EB),
      child: Column(
        children: [
          // Logo Badge
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: AppLogo(height: 22, isForDarkBackground: true),
            ),
          ),
          const SizedBox(height: 4),

          // Main Navigation Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildNavItem(
                  title: 'Overview',
                  assetPath: AppAssets.overview,
                  fallbackIcon: Icons.grid_view_rounded,
                  pageKey: 'Overview',
                ),
                _buildNavItem(
                  title: 'Masjid',
                  assetPath: AppAssets.masjid,
                  fallbackIcon: Icons.mosque_outlined,
                  pageKey: 'Masjid',
                ),
                _buildNavItem(
                  title: 'Executive',
                  assetPath: AppAssets.executive,
                  fallbackIcon: Icons.people_alt_outlined,
                  pageKey: 'Executive',
                ),

                // Digital Clock Section (White Container Box when active)
                if (isDigitalClockActive)
                  _buildDigitalClockExpandedSection()
                else
                  _buildNavItem(
                    title: 'Digital Clock',
                    assetPath: AppAssets.digitalClock,
                    fallbackIcon: Icons.access_time_rounded,
                    pageKey: 'Digital Clock',
                  ),

                _buildNavItem(
                  title: 'Distributors',
                  assetPath: AppAssets.distributors,
                  fallbackIcon: Icons.local_shipping_outlined,
                  pageKey: 'Distributors',
                ),
                _buildNavItem(
                  title: 'Dispatch Management',
                  assetPath: AppAssets.dispatchManagement,
                  fallbackIcon: Icons.assignment_outlined,
                  pageKey: 'Dispatch Management',
                ),

                // Reports Section (White Container Box when active)
                if (isReportsActive)
                  _buildReportsExpandedSection()
                else
                  _buildNavItem(
                    title: 'Reports',
                    assetPath: AppAssets.masjid,
                    fallbackIcon: Icons.mosque_outlined,
                    pageKey: 'Masjid Report',
                  ),

                _buildNavItem(
                  title: 'Communication',
                  assetPath: AppAssets.communication,
                  fallbackIcon: Icons.chat_bubble_outline_rounded,
                  pageKey: 'Communication',
                ),
              ],
            ),
          ),

          // Footer Navigation Items
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                _buildNavItem(
                  title: 'Settings',
                  assetPath: AppAssets.settings,
                  fallbackIcon: Icons.settings_outlined,
                  pageKey: 'Settings',
                ),
                const SizedBox(height: 4),
                _buildNavItem(
                  title: 'Log Out',
                  assetPath: AppAssets.logout,
                  fallbackIcon: Icons.logout_rounded,
                  pageKey: 'Log Out',
                  onTap: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportsExpandedSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header inside White Card
          InkWell(
            onTap: () => onPageSelected('Masjid Report'),
            borderRadius: BorderRadius.circular(6),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.mosque_outlined,
                    size: 16,
                    color: Color(0xFF2563EB),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Reports',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Sub-items
          _buildBulletSubItem(
            title: 'Masjid Report',
            pageKey: 'Masjid Report',
            isSelected: activePage == 'Masjid Report' || activePage == 'Reports',
          ),
          _buildBulletSubItem(
            title: 'Executive Report',
            pageKey: 'Executive Report',
            isSelected: activePage == 'Executive Report',
          ),
        ],
      ),
    );
  }

  Widget _buildDigitalClockExpandedSection() {
    final isManagementActive = activePage.contains('Management') ||
        activePage.contains('Assign') ||
        activePage.contains('Assigned');
    final isProductionActive = !isManagementActive;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header inside White Card
          InkWell(
            onTap: () => onPageSelected('Clock Production'),
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.digitalClock,
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF2563EB),
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Digital Clock',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Section 1: Clock Production
          _buildSectionHeaderItem(
            title: 'Clock Production',
            pageKey: 'Clock Production',
            icon: Icons.precision_manufacturing_outlined,
            isSelected: isProductionActive && (activePage == 'Clock Production' || activePage == 'Production Stocks'),
          ),

          // Sub-items under Clock Production
          if (isProductionActive) ...[
            _buildBulletSubItem(
              title: 'Masjid Clock',
              pageKey: 'Masjid Clock Production',
              isSelected: activePage == 'Masjid Clock Production' || activePage == 'Clock Production' || activePage == 'Digital Clock',
            ),
            _buildBulletSubItem(
              title: 'Home Clock',
              pageKey: 'Home Clock Production',
              isSelected: activePage == 'Home Clock Production',
            ),
          ],

          // Section 2: Clock Management
          _buildSectionHeaderItem(
            title: 'Clock Management',
            pageKey: 'Clock Management',
            icon: Icons.dashboard_outlined,
            isSelected: isManagementActive && (activePage == 'Clock Management' || activePage.contains('Assign')),
          ),

          // Sub-items under Clock Management
          if (isManagementActive) ...[
            _buildBulletSubItem(
              title: 'Masjid Clock',
              pageKey: 'Masjid Clock Management',
              isSelected: activePage == 'Masjid Clock Management' || activePage == 'Assign Masjid Device',
            ),
            _buildBulletSubItem(
              title: 'Home Clock',
              pageKey: 'Home Clock Management',
              isSelected: activePage == 'Home Clock Management' || activePage == 'Assign Home Device',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeaderItem({
    required String title,
    required String pageKey,
    required IconData icon,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.only(left: 4, top: 2, bottom: 2, right: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onPageSelected(pageKey),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFEFF6FF) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 13,
                  color: const Color(0xFF2563EB),
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: const Color(0xFF2563EB),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBulletSubItem({
    required String title,
    required String pageKey,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.only(left: 18, top: 1, bottom: 1, right: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onPageSelected(pageKey),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFEFF6FF) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.fiber_manual_record,
                  size: 5,
                  color: Color(0xFF2563EB),
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: const Color(0xFF2563EB),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String title,
    required String assetPath,
    required IconData fallbackIcon,
    required String pageKey,
    VoidCallback? onTap,
  }) {
    final isSelected = activePage == pageKey;

    return Container(
      margin: const EdgeInsets.only(bottom: 3),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () => onPageSelected(pageKey),
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  assetPath,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    isSelected ? const Color(0xFF2563EB) : Colors.white,
                    BlendMode.srcIn,
                  ),
                  placeholderBuilder: (context) => Icon(
                    fallbackIcon,
                    size: 16,
                    color: isSelected ? const Color(0xFF2563EB) : Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? const Color(0xFF2563EB) : Colors.white,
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
