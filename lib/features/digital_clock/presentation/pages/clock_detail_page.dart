import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../bloc/digital_clock_bloc.dart';
import '../bloc/digital_clock_state.dart';

class ClockDetailPage extends StatefulWidget {
  final String activePage;

  const ClockDetailPage({
    super.key,
    this.activePage = 'Masjid Clock Management',
  });

  @override
  State<ClockDetailPage> createState() => _ClockDetailPageState();
}

class _ClockDetailPageState extends State<ClockDetailPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late String _activePage;
  int _selectedTabIndex = 0; // 0: Overview, 1: Software & warranty, 2: Activity & Remarks

  @override
  void initState() {
    super.initState();
    _activePage = widget.activePage;
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: const Text(
          'Confirm Log Out',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        content: const Text(
          'Are you sure you want to log out of Jamaath Management?',
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthBloc>().add(SignOutRequestedEvent());
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            child: const Text('Log Out', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _navigateToPage(String pageKey) {
    if (pageKey == 'Overview') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      setState(() => _activePage = pageKey);
      Navigator.of(context).pop();
    }
  }

  void _showAddRemarkDialog() {
    final remarkCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Remark', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: remarkCtrl,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Enter remark details...'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (remarkCtrl.text.trim().isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Remark added successfully!'), backgroundColor: AppColors.success),
                );
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add Remark'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 1024;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: isDesktop
          ? null
          : Drawer(
              child: Sidebar(
                activePage: _activePage,
                onPageSelected: (page) => _navigateToPage(page),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: _activePage,
              onPageSelected: (page) => _navigateToPage(page),
              onLogout: _handleLogout,
            ),
          Expanded(
            child: BlocBuilder<DigitalClockBloc, DigitalClockState>(
              builder: (context, state) {
                if (state is DigitalClockLoadedState && state.selectedClock != null) {
                  final clock = state.selectedClock!;
                  final isHome = clock.category == 'Home Clock' || clock.deviceId.contains('HC');

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Header Row (Title 20px Bold 700, Subtitle 14px Regular 400 - NO Back Arrow per Section 13)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isHome ? 'Home Clock Production' : 'Masjid Clock Production',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Digital Clock > ${isHome ? "Home Clock" : "Masjid Clock"} > ${clock.deviceId}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            SizedBox(
                              width: 200,
                              height: 36,
                              child: TextField(
                                style: const TextStyle(fontSize: 13),
                                decoration: InputDecoration(
                                  hintText: 'Search...',
                                  hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: SvgPicture.asset(AppAssets.search, width: 16, height: 16),
                                  ),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              height: 36,
                              width: 36,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                ),
                                child: const Icon(Icons.download, color: Colors.white, size: 18),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 36,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  padding: const EdgeInsets.symmetric(horizontal: 18),
                                ),
                                child: const Text('EDIT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Header Summary Card with #F3F5F8 Background (Section 5.B)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F5F8), // Background colour: #F3F5F8
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: UnconstrainedBox(
                                  child: SvgPicture.asset(
                                    AppAssets.digitalClock,
                                    width: 32,
                                    height: 32,
                                    colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        _buildInfoTile('Clock ID', clock.deviceId),
                                        _buildInfoTile('Clock Model', clock.clockModel),
                                        _buildInfoTile('MAC Address', clock.macAddress),
                                        _buildInfoTile('Firmware Version', clock.firmwareVersion),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        _buildInfoTile('Display Type', clock.hardwareVersion),
                                        _buildInfoTile('Visits Month', clock.displayType),
                                        _buildInfoTile('Assigned Masjids', '18'),
                                        _buildInfoTile('Screen Size', clock.screenSize),
                                        _buildInfoTile('Production Date', clock.productionDate),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Tabs Bar (Overview, Software & warranty, Activity & Remarks)
                        Container(
                          decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
                          ),
                          child: Row(
                            children: [
                              _buildTabItem('Overview', 0),
                              _buildTabItem('Software & warranty', 1),
                              _buildTabItem('Activity & Remarks', 2),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // TAB 0: OVERVIEW (Figma Screenshot 3)
                        if (_selectedTabIndex == 0) ...[
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isHome ? 'Device & Home information' : 'Device & Masjid information',
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildInfoTile('Device ID', clock.deviceId),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Assigned Date', '18 Sep 2026'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('City', 'Chennai'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Device Status', 'Online', valueColor: AppColors.success),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildInfoTile('Device Model', 'Digital Clock Pro'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile(isHome ? 'Home Name' : 'Masjid Name', clock.masjidName ?? 'Masjid Noor'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('State', 'Tamil Nadu'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Prayer Sync', 'Synced'),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildInfoTile('Distributor', clock.distributor ?? 'ABC Digital Solutions'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile(isHome ? 'Home Code' : 'Masjid Code', clock.masjidId ?? 'M00421'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('PIN Code', '600040'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Installation', 'Completed', valueColor: AppColors.success),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _buildInfoTile('Assigned Executive', clock.executive ?? 'Abdul Rahman (E00021)'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Address', '12, 2nd Street, Anna Nagar'),
                                          const SizedBox(height: 16),
                                          _buildInfoTile('Installation Date', '18 Sep 2026'),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ]

                        // TAB 1: SOFTWARE & WARRANTY (Figma Screenshot 4)
                        else if (_selectedTabIndex == 1) ...[
                          Column(
                            children: [
                              // Box 1: Software & warranty details
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Software & warranty details', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(child: _buildInfoTile('Firmware Status', 'Up to date')),
                                        Expanded(child: _buildInfoTile('Warranty Start Date', '18 Sep 2026')),
                                        Expanded(child: _buildInfoTile('Warranty End Date', '17 Sep 2029')),
                                        Expanded(child: _buildInfoTile('Warranty Status', 'Active', valueColor: AppColors.success)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Box 2: Connectivity summary
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Connectivity summary', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(child: _buildInfoTile('Current Status', 'Online', valueColor: AppColors.success)),
                                        Expanded(child: _buildInfoTile('Connection Type', 'Wi-Fi')),
                                        Expanded(child: _buildInfoTile('Network Name', 'MASJID-NOOR-WIFI')),
                                        Expanded(child: _buildInfoTile('Signal Strength', '86%', valueColor: AppColors.success)),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(child: _buildInfoTile('Server Connection', 'Connected')),
                                        Expanded(child: _buildInfoTile('Device IP Address', '192.168.1.105')),
                                        Expanded(child: _buildInfoTile('Connection Uptime', '99.4% over the last 30 days')),
                                        const Expanded(child: SizedBox.shrink()),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ]

                        // TAB 2: ACTIVITY & REMARKS (Figma Screenshot 5)
                        else if (_selectedTabIndex == 2) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left Card: Activity Timeline
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('Activity', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                      const SizedBox(height: 16),
                                      ListView.separated(
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: 5,
                                        separatorBuilder: (context, index) => const Divider(height: 24),
                                        itemBuilder: (context, index) {
                                          final logs = [
                                            {'title': 'Started visit at Masjid Noor', 'time': '25 Sep 2026 - 10:30 AM'},
                                            {'title': 'Follow-up completed for Masjid Rahman', 'time': '24 Sep 2026 - 04:15 PM'},
                                            {'title': 'Masjid information updated — Masjid Umar', 'time': '24 Sep 2026 - 02:00 PM'},
                                            {'title': 'Visited Masjid Bilal', 'time': '23 Sep 2026 - 05:30 PM'},
                                            {'title': 'New Masjid added — Masjid Al-Huda', 'time': '23 Sep 2026 - 11:00 AM'},
                                          ];
                                          final log = logs[index];

                                          return Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  log['title']!,
                                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                                                ),
                                              ),
                                              Text(log['time']!, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Right Card: Remarks
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('Remark', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                          SizedBox(
                                            height: 32,
                                            child: OutlinedButton(
                                              onPressed: _showAddRemarkDialog,
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor: AppColors.primary,
                                                side: const BorderSide(color: AppColors.primary, width: 1.5),
                                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                              ),
                                              child: const Text('ADD REMARKS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      ListView.separated(
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: 4,
                                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                                        itemBuilder: (context, index) {
                                          final remarks = [
                                            {'text': 'Collected committee details and verified prayer timings.', 'time': '25 Sep 2026 - 10:30 AM', 'author': 'Abdul Rahman'},
                                            {'text': 'Discussed JAMAATHI Digital Clock, Committee requested a product demonstration.', 'time': '23 Sep 2026 - 05:30 PM', 'author': 'Admin'},
                                            {'text': 'Registration document is pending for verification.', 'time': '23 Sep 2026 - 11:00 AM', 'author': 'Abdul Rahman'},
                                            {'text': 'Collected committee details and verified prayer timings.', 'time': '22 Sep 2026 - 10:30 AM', 'author': 'Abdul Rahman'},
                                          ];
                                          final rem = remarks[index];

                                          return Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: AppColors.background,
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: AppColors.border),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(rem['text']!, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary)),
                                                const SizedBox(height: 8),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(rem['time']!, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                                    Text(rem['author']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 32),
                      ],
                    ),
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String label, int index) {
    final isSelected = _selectedTabIndex == index;

    return InkWell(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value, {Color? valueColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
