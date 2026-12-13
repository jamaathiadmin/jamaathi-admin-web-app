import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../../dashboard/presentation/widgets/header.dart';
import '../bloc/masjid_bloc.dart';
import '../bloc/masjid_event.dart';
import '../bloc/masjid_state.dart';
import '../widgets/masjid_map_view.dart';
import '../widgets/committee_table.dart';
import '../widgets/prayer_times_table.dart';

class MasjidDetailPage extends StatefulWidget {
  const MasjidDetailPage({super.key});

  @override
  State<MasjidDetailPage> createState() => _MasjidDetailPageState();
}

class _MasjidDetailPageState extends State<MasjidDetailPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Masjid';
  int _selectedTabIndex = 0; // 0: Overview, 1: Prayer Times, 2: Masjid Clocks, 3: Activity & Remarks

  // Checkbox Selection Sets for Tab 3 Tables
  final Set<String> _activitySelected = {};
  final Set<String> _remarksSelected = {};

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

  void _showAddCommitteeDialog(String masjidId) {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController(text: 'Committee Member');
    final mobileCtrl = TextEditingController(text: '+91 98888 88888');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Committee Member', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 12),
            TextField(controller: roleCtrl, decoration: const InputDecoration(labelText: 'Role')),
            const SizedBox(height: 12),
            TextField(controller: mobileCtrl, decoration: const InputDecoration(labelText: 'Mobile No')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isNotEmpty) {
                context.read<MasjidBloc>().add(
                      AddCommitteeMemberEvent(
                        masjidId: masjidId,
                        name: nameCtrl.text.trim(),
                        role: roleCtrl.text.trim(),
                        mobile: mobileCtrl.text.trim(),
                      ),
                    );
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add Member'),
          ),
        ],
      ),
    );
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
            child: Column(
              children: [
                Header(
                  title: 'Masjid Details',
                  subtitle: 'Manage masjid profile and assigned clocks.',
                  onMenuPressed:
                      isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<MasjidBloc, MasjidState>(
                    builder: (context, state) {
                      if (state is MasjidLoadingState) {
                        return ShimmerLoading.managementPagePlaceholder();
                      } else if (state is MasjidLoadedState && state.selectedMasjid != null) {
                        final masjid = state.selectedMasjid!;

                        return SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top Bar with Search & Edit
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.arrow_back),
                                    onPressed: () => Navigator.of(context).pop(),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Masjid Detailed',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const Spacer(),
                                  // Search Field
                                  SizedBox(
                                    width: 220,
                                    height: 36,
                                    child: TextField(
                                      style: const TextStyle(fontSize: 13),
                                      decoration: InputDecoration(
                                        hintText: 'Search Masjid...',
                                        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                        prefixIcon: Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: SvgPicture.asset(
                                            AppAssets.search,
                                            width: 16,
                                            height: 16,
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(6),
                                          borderSide: const BorderSide(color: AppColors.border),
                                        ),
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
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Editing Masjid details...')),
                                        );
                                      },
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

                              // Masjid Header Summary Card (Figma Screenshots)
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryLight,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: UnconstrainedBox(
                                        child: SvgPicture.asset(
                                          AppAssets.masjid,
                                          width: 24,
                                          height: 24,
                                          colorFilter: const ColorFilter.mode(
                                            AppColors.primary,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Name', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                              const SizedBox(height: 2),
                                              Text(
                                                '${masjid.name} (${masjid.id})',
                                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Location', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                              const SizedBox(height: 2),
                                              Text(masjid.address, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Madhab', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                              const SizedBox(height: 2),
                                              Text(masjid.madhab, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Status', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                              const SizedBox(height: 2),
                                              Text(
                                                masjid.status,
                                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.success),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Tabs Bar (Overview, Prayer Times, Masjid Clocks, Activity & Remarks)
                              Container(
                                decoration: const BoxDecoration(
                                  border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
                                ),
                                child: Row(
                                  children: [
                                    _buildTabItem('Overview', 0),
                                    _buildTabItem('Prayer Times', 1),
                                    _buildTabItem('Masjid Clocks', 2),
                                    _buildTabItem('Activity & Remarks', 3),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // TAB 0: OVERVIEW TAB CONTENT (Figma Screenshot 1 & 4)
                              if (_selectedTabIndex == 0) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Masjid Information Box (Organized Horizontal Rows)
                                    Expanded(
                                      flex: 65,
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
                                            const Text(
                                              'Masjid Information',
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                            const SizedBox(height: 16),

                                            // Row 1
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(child: _buildInfoTile('Masjid Name', masjid.name)),
                                                Expanded(child: _buildInfoTile('Movements', masjid.movements)),
                                                Expanded(child: _buildInfoTile('Madhab', masjid.madhab)),
                                                Expanded(child: _buildInfoTile('Address', masjid.address)),
                                              ],
                                            ),
                                            const SizedBox(height: 16),

                                            // Row 2
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(child: _buildInfoTile('Established Year', masjid.establishedYear)),
                                                Expanded(child: _buildInfoTile('Capacity', masjid.capacity)),
                                                Expanded(child: _buildInfoTile('Registration Number', masjid.registrationNumber)),
                                                Expanded(child: _buildInfoTile('Latitude', '${masjid.latitude}')),
                                              ],
                                            ),
                                            const SizedBox(height: 16),

                                            // Row 3
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(child: _buildInfoTile('Longitude', '${masjid.longitude}')),
                                                Expanded(
                                                  child: _buildInfoTile(
                                                    'Masjid Status',
                                                    masjid.status,
                                                    valueColor: AppColors.success,
                                                  ),
                                                ),
                                                const Expanded(child: SizedBox.shrink()),
                                                const Expanded(child: SizedBox.shrink()),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),

                                    // Map View Box (Figma Screenshot 1)
                                    Expanded(
                                      flex: 35,
                                      child: MasjidMapView(
                                        latitude: masjid.latitude,
                                        longitude: masjid.longitude,
                                        masjidName: masjid.name,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),

                                // Committee Details Section (Edge-to-Edge Divider, Curved Format)
                                CommitteeTable(
                                  committee: masjid.committee,
                                  onAddMember: () => _showAddCommitteeDialog(masjid.id),
                                  onDeleteMember: (sNo) {
                                    context.read<MasjidBloc>().add(
                                          DeleteCommitteeMemberEvent(masjidId: masjid.id, sNo: sNo),
                                        );
                                  },
                                ),
                              ]

                              // TAB 1: PRAYER TIMES TAB CONTENT
                              else if (_selectedTabIndex == 1) ...[
                                PrayerTimesTable(
                                  prayerTimes: masjid.prayerTimes,
                                ),
                              ]

                              // TAB 2: MASJID CLOCKS TAB CONTENT (Figma Screenshot 2)
                              else if (_selectedTabIndex == 2) ...[
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                        child: Text(
                                          'Masjid Clocks Details',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                      const Divider(color: Color(0xFF545455), thickness: 1, height: 1),
                                      Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(child: _buildInfoTile('Device ID', 'JAM-DCP-0032-2026')),
                                                Expanded(child: _buildInfoTile('Distributor', 'ABC Digital Solutions')),
                                                Expanded(child: _buildInfoTile('MAC Address', 'A4:7B:9C:32:11:8F')),
                                                Expanded(child: _buildInfoTile('Executive', 'Abdul Rahman')),
                                              ],
                                            ),
                                            const SizedBox(height: 20),
                                            Row(
                                              children: [
                                                Expanded(child: _buildInfoTile('Installation Date', '18 Sep 2026')),
                                                Expanded(child: _buildInfoTile('Last Sync', '05 Oct 2026, 06:42 PM')),
                                                Expanded(child: _buildInfoTile('Firmware', 'v2.4.1')),
                                                Expanded(
                                                  child: _buildInfoTile(
                                                    'Status',
                                                    'Online',
                                                    valueColor: AppColors.success,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ]

                              // TAB 3: ACTIVITY & REMARKS TAB CONTENT (Figma Screenshot 3)
                              else if (_selectedTabIndex == 3) ...[
                                // Table 1: Masjid Activity Table
                                _buildActivityTableSection(),
                                const SizedBox(height: 24),

                                // Table 2: Masjid Remarks Table
                                _buildRemarksTableSection(),
                              ],
                              const SizedBox(height: 32),
                            ],
                          ),
                        );
                      } else if (state is MasjidErrorState) {
                        return Center(child: Text('Error: ${state.message}'));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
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

  // TAB 3: Activity Table Widget (Figma Screenshot 3)
  Widget _buildActivityTableSection() {
    final activities = [
      {'sNo': '01', 'desc': 'Fajr prayer time updated from 04:50 AM to 04:55 AM', 'type': 'Prayer Time Change', 'by': 'Masjid Committee', 'role': 'Committee Member', 'time': '11 Oct 2026, 10:15 AM', 'status': 'Pending'},
      {'sNo': '02', 'desc': 'Clock connected successfully to Wi-Fi', 'type': 'Device Connectivity', 'by': 'System', 'role': '-', 'time': '10 Oct 2026, 03:50 PM', 'status': 'Completed'},
      {'sNo': '03', 'desc': 'Prayer timings synchronized with digital clock', 'type': 'Prayer Sync', 'by': 'System', 'role': '-', 'time': '10 Oct 2026, 03:55 PM', 'status': 'Pending'},
      {'sNo': '04', 'desc': 'Digital clock installed successfully', 'type': 'Clock Installation', 'by': 'Abdul Rahman', 'role': 'Executive', 'time': '11 Oct 2026, 10:30 AM', 'status': 'Completed'},
      {'sNo': '05', 'desc': 'Digital clock reconnected successfully', 'type': 'Device Status', 'by': 'System', 'role': '-', 'time': '10 Oct 2026, 01:35 PM', 'status': 'Pending'},
    ];

    final isAllSel = activities.every((a) => _activitySelected.contains(a['sNo']));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Text(
                  'Masjid Activity Table',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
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
                const SizedBox(width: 8),
                SizedBox(
                  width: 34,
                  height: 34,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: SvgPicture.asset(AppAssets.filter, width: 34, height: 34),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // Edge-to-Edge Divider below Heading (#545455)
          const Divider(
            color: Color(0xFF545455),
            thickness: 1,
            height: 1,
          ),

          // End-to-End Table Area
          LayoutBuilder(
            builder: (context, constraints) {
              const int numColumns = 9;
              const double horizontalMargin = 20.0;
              const double estimatedContentWidth = 720.0;
              final double availableWidth = constraints.maxWidth - (horizontalMargin * 2);
              final double computedSpacing = (availableWidth - estimatedContentWidth) / (numColumns - 1);
              final double columnSpacing = computedSpacing.clamp(14.0, 80.0);

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: DataTable(
                    showCheckboxColumn: false,
                    horizontalMargin: horizontalMargin,
                    columnSpacing: columnSpacing,
                    headingRowHeight: 44,
                    dataRowMinHeight: 48,
                    dataRowMaxHeight: 52,
                    headingRowColor: WidgetStateProperty.all(Colors.white),
                    columns: [
                      DataColumn(
                        label: AppCheckbox(
                          value: isAllSel,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                _activitySelected.addAll(activities.map((a) => a['sNo']!));
                              } else {
                                _activitySelected.clear();
                              }
                            });
                          },
                        ),
                      ),
                      DataColumn(label: _buildHeaderCell('S. No')),
                      DataColumn(label: _buildHeaderCell('Activity Description')),
                      DataColumn(label: _buildHeaderCell('Activity Type')),
                      DataColumn(label: _buildHeaderCell('Performed By')),
                      DataColumn(label: _buildHeaderCell('Role')),
                      DataColumn(label: _buildHeaderCell('Date & Time')),
                      DataColumn(label: _buildHeaderCell('Flag Status')),
                      DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                    ],
                    rows: activities.map((act) {
                      final isSel = _activitySelected.contains(act['sNo']);
                      final isPending = act['status'] == 'Pending';

                      return DataRow(
                        selected: isSel,
                        cells: [
                          DataCell(
                            AppCheckbox(
                              value: isSel,
                              onChanged: (val) {
                                setState(() {
                                  if (val == true) {
                                    _activitySelected.add(act['sNo']!);
                                  } else {
                                    _activitySelected.remove(act['sNo']!);
                                  }
                                });
                              },
                            ),
                          ),
                          DataCell(Text(act['sNo']!, style: const TextStyle(fontSize: 13))),
                          DataCell(Text(act['desc']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))),
                          DataCell(Text(act['type']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                          DataCell(Text(act['by']!, style: const TextStyle(fontSize: 12))),
                          DataCell(Text(act['role']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                          DataCell(Text(act['time']!, style: const TextStyle(fontSize: 12, color: AppColors.textMuted))),
                          DataCell(StatusBadge(status: act['status']!)),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            },
          ),
          const Divider(color: AppColors.border, height: 1),

          // Pagination Bar with Padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Text('Show rows:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
                  child: const Text('10 items', style: TextStyle(fontSize: 13)),
                ),
                const Spacer(),
                IconButton(icon: const Icon(Icons.chevron_left, size: 20), onPressed: () {}),
                ...[1, 2, 3].map((p) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: p == 1 ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('$p', style: TextStyle(color: p == 1 ? Colors.white : AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
                )),
                const Text(' ... 50 '),
                IconButton(icon: const Icon(Icons.chevron_right, size: 20), onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: Remarks Table Widget (Figma Screenshot 3)
  Widget _buildRemarksTableSection() {
    final remarks = [
      {'sNo': '01', 'comment': 'Digital clock installation completed successfully in the main prayer hall.', 'by': 'Abdul Rahman', 'role': 'Executive', 'time': '11 Oct 2026, 10:15 AM'},
      {'sNo': '02', 'comment': 'Fajr prayer timing updated as requested by the Masjid Committee.', 'by': 'Rahman', 'role': 'Admin', 'time': '10 Oct 2026, 03:50 PM'},
      {'sNo': '03', 'comment': 'Clock Wi-Fi connectivity checked and working properly.', 'by': 'Abdul Rahman', 'role': 'Support Team', 'time': '10 Oct 2026, 03:55 PM'},
      {'sNo': '04', 'comment': 'Clock went offline; connectivity verification is required.', 'by': 'Rahman', 'role': 'System Admin', 'time': '11 Oct 2026, 10:30 AM'},
      {'sNo': '05', 'comment': 'Prayer timings synchronized successfully after the update.', 'by': 'Abdul Rahman', 'role': 'Support Team', 'time': '10 Oct 2026, 01:35 PM'},
    ];

    final isAllSel = remarks.every((r) => _remarksSelected.contains(r['sNo']));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Text(
                  'Masjid Remarks Table',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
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
                  height: 34,
                  child: OutlinedButton(
                    onPressed: _showAddRemarkDialog,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary, width: 1.5),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('ADD REMARKS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 34,
                  height: 34,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: SvgPicture.asset(AppAssets.filter, width: 34, height: 34),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // Edge-to-Edge Divider below Heading (#545455)
          const Divider(
            color: Color(0xFF545455),
            thickness: 1,
            height: 1,
          ),

          // End-to-End Table Area
          LayoutBuilder(
            builder: (context, constraints) {
              const int numColumns = 7;
              const double horizontalMargin = 20.0;
              const double estimatedContentWidth = 620.0;
              final double availableWidth = constraints.maxWidth - (horizontalMargin * 2);
              final double computedSpacing = (availableWidth - estimatedContentWidth) / (numColumns - 1);
              final double columnSpacing = computedSpacing.clamp(14.0, 100.0);

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: DataTable(
                    showCheckboxColumn: false,
                    horizontalMargin: horizontalMargin,
                    columnSpacing: columnSpacing,
                    headingRowHeight: 44,
                    dataRowMinHeight: 48,
                    dataRowMaxHeight: 52,
                    headingRowColor: WidgetStateProperty.all(Colors.white),
                    columns: [
                      DataColumn(
                        label: AppCheckbox(
                          value: isAllSel,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                _remarksSelected.addAll(remarks.map((r) => r['sNo']!));
                              } else {
                                _remarksSelected.clear();
                              }
                            });
                          },
                        ),
                      ),
                      DataColumn(label: _buildHeaderCell('S. No')),
                      DataColumn(label: _buildHeaderCell('Remark / Comment')),
                      DataColumn(label: _buildHeaderCell('Added By')),
                      DataColumn(label: _buildHeaderCell('Role')),
                      DataColumn(label: _buildHeaderCell('Date & Time')),
                      DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                    ],
                    rows: remarks.map((rem) {
                      final isSel = _remarksSelected.contains(rem['sNo']);

                      return DataRow(
                        selected: isSel,
                        cells: [
                          DataCell(
                            AppCheckbox(
                              value: isSel,
                              onChanged: (val) {
                                setState(() {
                                  if (val == true) {
                                    _remarksSelected.add(rem['sNo']!);
                                  } else {
                                    _remarksSelected.remove(rem['sNo']!);
                                  }
                                });
                              },
                            ),
                          ),
                          DataCell(Text(rem['sNo']!, style: const TextStyle(fontSize: 13))),
                          DataCell(Text(rem['comment']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))),
                          DataCell(Text(rem['by']!, style: const TextStyle(fontSize: 12))),
                          DataCell(Text(rem['role']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                          DataCell(Text(rem['time']!, style: const TextStyle(fontSize: 12, color: AppColors.textMuted))),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            },
          ),
          const Divider(color: AppColors.border, height: 1),

          // Pagination Bar with Padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Text('Show rows:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
                  child: const Text('10 items', style: TextStyle(fontSize: 13)),
                ),
                const Spacer(),
                IconButton(icon: const Icon(Icons.chevron_left, size: 20), onPressed: () {}),
                ...[1, 2, 3].map((p) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: p == 1 ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('$p', style: TextStyle(color: p == 1 ? Colors.white : AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
                )),
                const Text(' ... 50 '),
                IconButton(icon: const Icon(Icons.chevron_right, size: 20), onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppColors.textSecondary,
  );

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(
            Icons.unfold_more,
            size: 14,
            color: Color(0xFF94A3B8),
          ),
        ],
      ],
    );
  }
}
