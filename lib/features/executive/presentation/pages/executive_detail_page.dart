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
import '../../domain/entities/executive_detail.dart';
import '../../domain/entities/executive_remark.dart';
import '../bloc/executive_bloc.dart';
import '../bloc/executive_state.dart';
import '../bloc/executive_event.dart';

class ExecutiveDetailPage extends StatefulWidget {
  const ExecutiveDetailPage({super.key});

  @override
  State<ExecutiveDetailPage> createState() => _ExecutiveDetailPageState();
}

class _ExecutiveDetailPageState extends State<ExecutiveDetailPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Executive';
  int _selectedTabIndex = 0; // 0: Overview, 1: Masjid Activity, 2: Activity & Remarks, 3: Area Assignment
  final Set<String> _areaSelected = {};
  final Set<String> _masjidTableSelected = {};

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

  void _showAddRemarkDialog(ExecutiveDetail exec) {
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
                final newRemarks = List<ExecutiveRemark>.from(exec.remarks)
                  ..insert(0, ExecutiveRemark(
                    text: remarkCtrl.text.trim(),
                    timestamp: 'Just now',
                    author: exec.name,
                  ));
                final updated = exec.copyWith(remarks: newRemarks);
                context.read<ExecutiveBloc>().add(SaveExecutiveEvent(updated));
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
                  title: 'Executive Details',
                  subtitle: 'Manage executive profile, assigned masjids and field activity.',
                  onMenuPressed:
                      isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<ExecutiveBloc, ExecutiveState>(
                    builder: (context, state) {
                      if (state is ExecutiveLoadingState) {
                        return ShimmerLoading.managementPagePlaceholder();
                      } else if (state is ExecutiveLoadedState && state.selectedExecutive != null) {
                        final exec = state.selectedExecutive!;

                        return SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top Bar with Search, Edit & Assign
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.arrow_back),
                                    onPressed: () => Navigator.of(context).pop(),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Executive > ${exec.id}',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    width: 220,
                                    height: 36,
                                    child: TextField(
                                      style: const TextStyle(fontSize: 13),
                                      decoration: InputDecoration(
                                        hintText: 'Search executive...',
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
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    height: 36,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                        padding: const EdgeInsets.symmetric(horizontal: 18),
                                      ),
                                      child: const Text('+ ASSIGN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Executive Profile Summary Card
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 24,
                                          backgroundColor: AppColors.primaryLight,
                                          child: Text(
                                            exec.name.isNotEmpty ? exec.name[0] : 'E',
                                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              _buildInfoTile('Name', '${exec.name} (${exec.id})'),
                                              _buildInfoTile('Location', '${exec.area}, ${exec.city}'),
                                              _buildInfoTile('Designation', exec.designation),
                                              _buildInfoTile('Status', exec.status, valueColor: AppColors.success),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    const Divider(color: AppColors.border, height: 1),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        _buildCounterItem('Masjids Added', '${exec.masjidsAdded}'),
                                        _buildCounterItem('Visits Month', '${exec.visitsMonth}'),
                                        _buildCounterItem('Assigned Masjids', '${exec.assignedMasjids}'),
                                        _buildCounterItem('Pending Follow-ups', '${exec.pendingFollowups}'),
                                        _buildCounterItem('Active Leads', '${exec.activeLeads}'),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Tabs Bar
                              Container(
                                decoration: const BoxDecoration(
                                  border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
                                ),
                                child: Row(
                                  children: [
                                    _buildTabItem('Overview', 0),
                                    _buildTabItem('Masjid Activity', 1),
                                    _buildTabItem('Activity & Remarks', 2),
                                    _buildTabItem('Area Assignment', 3),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // TAB 0: Overview Tab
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
                                      const Text('Executive Personal Information', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                      const SizedBox(height: 16),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                _buildInfoTile('Executive ID', exec.id),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Date of Birth', exec.dob),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Aadhar No.', exec.aadharNo),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('State', exec.state),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                _buildInfoTile('Full Name', exec.name),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Gender', exec.gender),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Address Line 1', exec.addressLine1),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Country', exec.country),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                _buildInfoTile('Mobile Number', exec.mobile),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Email Address', exec.email),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Area / City', '${exec.area}, ${exec.city}'),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                _buildInfoTile('WhatsApp Number', exec.whatsapp),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Blood Group', exec.bloodGroup),
                                                const SizedBox(height: 16),
                                                _buildInfoTile('Pincode', exec.pincode),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ]

                              // TAB 1: Masjid Activity View
                              else if (_selectedTabIndex == 1) ...[
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                        child: Row(
                                          children: [
                                            const Text('Masjid Table List', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                                                onPressed: () {},
                                                style: OutlinedButton.styleFrom(
                                                  foregroundColor: AppColors.primary,
                                                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                                ),
                                                child: const Text('EXPORT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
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
                                      const Divider(color: Color(0xFF545455), thickness: 1, height: 1),
                                      LayoutBuilder(
                                        builder: (context, constraints) {
                                          const int numColumns = 10;
                                          const double horizontalMargin = 20.0;
                                          const double estimatedContentWidth = 820.0;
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
                                                      value: exec.masjidActivities.isNotEmpty && exec.masjidActivities.every((a) => _masjidTableSelected.contains(a.masjidId)),
                                                      onChanged: (val) {
                                                        setState(() {
                                                          if (val == true) {
                                                            _masjidTableSelected.addAll(exec.masjidActivities.map((a) => a.masjidId));
                                                          } else {
                                                            _masjidTableSelected.clear();
                                                          }
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  DataColumn(label: _buildHeaderCell('Masjid ID')),
                                                  DataColumn(label: _buildHeaderCell('Masjid Name')),
                                                  DataColumn(label: _buildHeaderCell('Location')),
                                                  DataColumn(label: _buildHeaderCell('Contact No.')),
                                                  DataColumn(label: _buildHeaderCell('Masjid Clock')),
                                                  DataColumn(label: _buildHeaderCell('Assigned')),
                                                  DataColumn(label: _buildHeaderCell('Last Visit')),
                                                  DataColumn(label: _buildHeaderCell('Status')),
                                                  DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                                                ],
                                                rows: exec.masjidActivities.map((act) {
                                                  final isSel = _masjidTableSelected.contains(act.masjidId);

                                                  return DataRow(
                                                    selected: isSel,
                                                    cells: [
                                                      DataCell(
                                                        AppCheckbox(
                                                          value: isSel,
                                                          onChanged: (val) {
                                                            setState(() {
                                                              if (val == true) {
                                                                _masjidTableSelected.add(act.masjidId);
                                                              } else {
                                                                _masjidTableSelected.remove(act.masjidId);
                                                              }
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      DataCell(Text(act.masjidId, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary))),
                                                      DataCell(Text(act.masjidName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                                                      DataCell(Text(act.location, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                                                      DataCell(Text(act.contactNo, style: const TextStyle(fontSize: 13))),
                                                      DataCell(_buildClockStatusText(act.clockStatus)),
                                                      DataCell(Text(act.assignedDate, style: const TextStyle(fontSize: 13))),
                                                      DataCell(Text(act.lastVisitDate, style: const TextStyle(fontSize: 13))),
                                                      DataCell(_buildActivityStatusBadge(act.status)),
                                                      DataCell(IconButton(icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary), onPressed: () {})),
                                                    ],
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const Divider(color: AppColors.border, height: 1),

                                      // Pagination Bar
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
                                ),
                              ]

                              // TAB 2: Activity & Remarks View
                              else if (_selectedTabIndex == 2) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                              itemCount: exec.activityLogs.length,
                                              separatorBuilder: (context, index) => const Divider(height: 24),
                                              itemBuilder: (context, index) {
                                                final log = exec.activityLogs[index];
                                                return Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        log.title,
                                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                                                      ),
                                                    ),
                                                    Text(log.timestamp, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                                  ],
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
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
                                                OutlinedButton(
                                                  onPressed: () => _showAddRemarkDialog(exec),
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: AppColors.primary,
                                                    side: const BorderSide(color: AppColors.primary, width: 1.5),
                                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                                  ),
                                                  child: const Text('ADD REMARKS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            ListView.separated(
                                              shrinkWrap: true,
                                              physics: const NeverScrollableScrollPhysics(),
                                              itemCount: exec.remarks.length,
                                              separatorBuilder: (context, index) => const SizedBox(height: 12),
                                              itemBuilder: (context, index) {
                                                final rem = exec.remarks[index];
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
                                                      Text(rem.text, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary)),
                                                      const SizedBox(height: 8),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(rem.timestamp, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                                          Text(rem.author, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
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
                              ]

                              // TAB 3: Area Assignment View
                              else if (_selectedTabIndex == 3) ...[
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                        child: Row(
                                          children: [
                                            const Text('Area List', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                                                onPressed: () {},
                                                style: OutlinedButton.styleFrom(
                                                  foregroundColor: AppColors.primary,
                                                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                                ),
                                                child: const Text('ADD', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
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
                                      const Divider(color: Color(0xFF545455), thickness: 1, height: 1),
                                      LayoutBuilder(
                                        builder: (context, constraints) {
                                          const int numColumns = 7;
                                          const double horizontalMargin = 20.0;
                                          const double estimatedContentWidth = 580.0;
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
                                                      value: exec.assignedAreas.isNotEmpty && exec.assignedAreas.every((a) => _areaSelected.contains(a.areaName)),
                                                      onChanged: (val) {
                                                        setState(() {
                                                          if (val == true) {
                                                            _areaSelected.addAll(exec.assignedAreas.map((a) => a.areaName));
                                                          } else {
                                                            _areaSelected.clear();
                                                          }
                                                        });
                                                      },
                                                    ),
                                                  ),
                                                  DataColumn(label: _buildHeaderCell('Area')),
                                                  DataColumn(label: _buildHeaderCell('Pincode')),
                                                  DataColumn(label: _buildHeaderCell('District')),
                                                  DataColumn(label: _buildHeaderCell('State')),
                                                  DataColumn(label: _buildHeaderCell('Country')),
                                                  DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                                                ],
                                                rows: exec.assignedAreas.map((area) {
                                                  final isSel = _areaSelected.contains(area.areaName);

                                                  return DataRow(
                                                    selected: isSel,
                                                    cells: [
                                                      DataCell(
                                                        AppCheckbox(
                                                          value: isSel,
                                                          onChanged: (val) {
                                                            setState(() {
                                                              if (val == true) {
                                                                _areaSelected.add(area.areaName);
                                                              } else {
                                                                _areaSelected.remove(area.areaName);
                                                              }
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      DataCell(Text(area.areaName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                                                      DataCell(Text(area.pinCode, style: const TextStyle(fontSize: 13))),
                                                      DataCell(Text(area.district, style: const TextStyle(fontSize: 13))),
                                                      DataCell(Text(area.state, style: const TextStyle(fontSize: 13))),
                                                      DataCell(Text(area.country, style: const TextStyle(fontSize: 13))),
                                                      DataCell(IconButton(icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary), onPressed: () {})),
                                                    ],
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(height: 32),
                            ],
                          ),
                        );
                      } else if (state is ExecutiveErrorState) {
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

  Widget _buildCounterItem(String title, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 2),
        Text(title, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ],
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

  Widget _buildClockStatusText(String status) {
    Color col;
    if (status == 'Interested' || status == 'Installed' || status == 'Online') {
      col = AppColors.success;
    } else if (status == 'Not-Interested' || status == 'Offline') {
      col = AppColors.error;
    } else {
      col = AppColors.primary;
    }

    return Text(
      status,
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: col),
    );
  }

  Widget _buildActivityStatusBadge(String status) {
    return StatusBadge(status: status);
  }
}
