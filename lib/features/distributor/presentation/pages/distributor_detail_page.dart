import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../domain/entities/distributor.dart';
import '../bloc/distributor_bloc.dart';
import '../bloc/distributor_state.dart';

class DistributorDetailPage extends StatefulWidget {
  const DistributorDetailPage({super.key});

  @override
  State<DistributorDetailPage> createState() => _DistributorDetailPageState();
}

class _DistributorDetailPageState extends State<DistributorDetailPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Distributors';
  int _selectedTabIndex = 0;

  final Set<String> _selectedRowIds = {};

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

  void _showOrderDetailsDialog(String orderId) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Container(
          width: 550,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Order Details — $orderId', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  IconButton(icon: const Icon(Icons.close, size: 20), onPressed: () => Navigator.of(context).pop()),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Dispatch Date: 28-10-2025', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const StatusBadge(status: 'Pending'),
                  const Text('Total Qty: 50', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  const Text('Received Qty: 00', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Model-wise Order Details', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 10),
              DataTable(
                columns: const [
                  DataColumn(label: Text('Model ID', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Model Name', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Ordered Qty', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Received Qty', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Status', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('MC-B', style: TextStyle(fontSize: 12))),
                    DataCell(Text('Masjid Clock - Big', style: TextStyle(fontSize: 12))),
                    DataCell(Text('25', style: TextStyle(fontSize: 12))),
                    DataCell(Text('0', style: TextStyle(fontSize: 12))),
                    DataCell(StatusBadge(status: 'Pending')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('MC-S', style: TextStyle(fontSize: 12))),
                    DataCell(Text('Masjid Clock - Small', style: TextStyle(fontSize: 12))),
                    DataCell(Text('25', style: TextStyle(fontSize: 12))),
                    DataCell(Text('0', style: TextStyle(fontSize: 12))),
                    DataCell(StatusBadge(status: 'Pending')),
                  ]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStockDetailsDialog(String modelId) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Stock Details > $modelId', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  IconButton(icon: const Icon(Icons.close, size: 20), onPressed: () => Navigator.of(context).pop()),
                ],
              ),
              const Divider(height: 20),
              DataTable(
                columns: const [
                  DataColumn(label: Text('Model ID', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Model Name', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Device ID', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                  DataColumn(label: Text('Status', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('MC-B', style: TextStyle(fontSize: 12))),
                    DataCell(Text('Masjid Clock - Big', style: TextStyle(fontSize: 12))),
                    DataCell(Text('JAM-MC-00012', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary))),
                    DataCell(StatusBadge(status: 'Available')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('MC-B', style: TextStyle(fontSize: 12))),
                    DataCell(Text('Masjid Clock - Big', style: TextStyle(fontSize: 12))),
                    DataCell(Text('JAM-MC-00013', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary))),
                    DataCell(StatusBadge(status: 'Assigned User')),
                  ]),
                ],
              ),
            ],
          ),
        ),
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
            child: BlocBuilder<DistributorBloc, DistributorState>(
              builder: (context, state) {
                if (state is DistributorLoadedState && state.selectedDistributor != null) {
                  final dist = state.selectedDistributor!;

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Section (Title 20px Bold 700, Subtitle 14px Regular 400 - NO Back Arrow per Section 13)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Distributors',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Distributors > ${dist.name} (${dist.id})',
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
                                  hintText: 'Search Distributors...',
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
                                child: const Text('+ ASSIGN CLOCK', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Header Summary Card with #F3F5F8 Background (Section 5.B)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F5F8), // Background colour: #F3F5F8
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              Row(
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
                                        AppAssets.distributors,
                                        width: 24,
                                        height: 24,
                                        colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        _buildInfoTile('Name', '${dist.name} (${dist.id})'),
                                        _buildInfoTile('Location', '${dist.city}, ${dist.state}'),
                                        _buildInfoTile('Managing Partner', dist.contactPerson),
                                        _buildInfoTile('Status', dist.status, valueColor: AppColors.success),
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
                                  _buildCounterItem('Assigned Executives', dist.executivesCount.toString().padLeft(2, '0')),
                                  _buildCounterItem('Total Clocks', '${dist.totalClocks}'),
                                  _buildCounterItem('Clocks Sold', '${dist.clocksSold}'),
                                  _buildCounterItem('Clocks in Hand', '${dist.clocksInHand}'),
                                  _buildCounterItem('Districts Assigned', dist.districtsAssigned.toString().padLeft(2, '0')),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Tabs Bar (Overview, Assigned Area, Executives, Masjids, Clock Orders, Clock Stocks, Clock Sales, Activity & Remarks)
                        Container(
                          decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildTabItem('Overview', 0),
                                _buildTabItem('Assigned Area', 1),
                                _buildTabItem('Executives', 2),
                                _buildTabItem('Masjids', 3),
                                _buildTabItem('Clock Orders', 4),
                                _buildTabItem('Clock Stocks', 5),
                                _buildTabItem('Clock Sales', 6),
                                _buildTabItem('Activity & Remarks', 7),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // TAB 0: OVERVIEW (Figma Screenshot 6)
                        if (_selectedTabIndex == 0) ...[
                          Column(
                            children: [
                              _buildOverviewBox1(dist),
                              const SizedBox(height: 16),
                              _buildOverviewBox2(dist),
                              const SizedBox(height: 16),
                              _buildOverviewBox3(dist),
                            ],
                          ),
                        ]

                        // TAB 1: ASSIGNED AREA (Figma Screenshot 7)
                        else if (_selectedTabIndex == 1) ...[
                          _buildTableCard(
                            title: 'Assigned Area List',
                            addButtonLabel: '+ ASSIGN AREA',
                            columns: ['Area Name', 'Pin Code', 'District', 'State', 'Country', 'Status'],
                            rows: [
                              ['Anna Nagar', '600040', 'Chennai', 'Tamilnadu', 'India', 'Active'],
                              ['Koyambedu', '600107', 'Chennai', 'Tamilnadu', 'India', 'Active'],
                            ],
                          ),
                        ]

                        // TAB 2: EXECUTIVES (Figma Screenshot 5)
                        else if (_selectedTabIndex == 2) ...[
                          _buildTableCard(
                            title: 'Executives Table List',
                            addButtonLabel: '+ ASSIGN EXECUTIVE',
                            columns: ['Executive ID', 'Executive Name', 'Contact No.', 'Assigned Date', 'Assigned Area', 'Masjids', 'Digital Clocks', 'Status'],
                            rows: [
                              ['E000154', 'Abdul Rahman', '+91 98888 82222', '25-09-2026', 'Anna Nagar, Koyambedu', '12', '20', 'Active'],
                              ['E000121', 'Mohammed Ali', '+91 98888 82222', '20-09-2026', 'Royapettah', '10', '15', 'Active'],
                            ],
                          ),
                        ]

                        // TAB 3: MASJIDS (Figma Screenshot 4)
                        else if (_selectedTabIndex == 3) ...[
                          _buildTableCard(
                            title: 'Masjids Table List',
                            columns: ['Masjid ID', 'Masjid Name', 'Location', 'Contact No.', 'Executive', 'Masjid Clock', 'Attached Date', 'Clock Status', 'Status'],
                            rows: [
                              ['M00421', 'Masjid Noor', 'Anna Nagar, Chennai', '+91 98888 88888', 'Abdul Rahman', 'MC-0032', '12-05-2026', 'Active', 'Active'],
                              ['M00423', 'Masjid Rahman', 'Royapettah, Chennai', '+91 98888 66660', 'Raghunandra Swamy', 'MC-0034', '18-07-2026', 'Active', 'Active'],
                              ['M00426', 'Masjid Umar', 'Mylapore, Chennai', '+91 98888 88881', 'Vishwanath', 'MC-0035', '22-08-2026', 'Active', 'Active'],
                              ['M00425', 'Masjid Rahman', 'T. Nagar, Chennai', '+91 90000 40092', 'Harvinder Singh', 'MC-0030', '28-09-2026', 'Active', 'Active'],
                              ['M00427', 'Masjid Bilal', 'Velachery, Chennai', '+91 95555 45583', 'Ravi Kumar', 'MC-0037', '05-10-2026', 'Active', 'Active'],
                            ],
                          ),
                        ]

                        // TAB 4: CLOCK ORDERS (Figma Screenshot 3)
                        else if (_selectedTabIndex == 4) ...[
                          _buildTableCard(
                            title: 'Clock Orders List',
                            columns: ['Order No.', 'Dispatch Date', 'Items', 'Total Qty', 'Received Qty', 'Clock Status'],
                            onRowClick: (r) => _showOrderDetailsDialog(r.first),
                            rows: [
                              ['ORD-1024', '28-10-2025', '3 Models', '60', '0', 'Pending'],
                              ['ORD-1023', '18-08-2025', '2 Models', '50', '45', 'Partial'],
                              ['ORD-1022', '20-06-2025', '1 Models', '10', '10', 'Completed'],
                              ['ORD-1021', '10-04-2025', '2 Models', '50', '50', 'Completed'],
                            ],
                          ),
                        ]

                        // TAB 5: CLOCK STOCKS (Figma Screenshot 2)
                        else if (_selectedTabIndex == 5) ...[
                          _buildTableCard(
                            title: 'Clock Stock List',
                            columns: ['Model ID', 'Clock Model Name', 'Received', 'Sold', 'Available'],
                            onRowClick: (r) => _showStockDetailsDialog(r.first),
                            rows: [
                              ['MC-B', 'Masjid Clock - Big', '60', '38', '22'],
                              ['MC-S', 'Masjid Clock - Small', '40', '12', '28'],
                              ['HC-B', 'Home Clock - Big', '48', '32', '16'],
                              ['HC-S', 'Home Clock - Small', '40', '20', '20'],
                            ],
                          ),
                        ]

                        // TAB 6: CLOCK SALES (Figma Screenshot 2)
                        else if (_selectedTabIndex == 6) ...[
                          _buildTableCard(
                            title: 'Masjid Table List',
                            columns: ['Masjid ID', 'Masjid Name', 'Masjid Clock', 'Area', 'City', 'State', 'Country', 'Contact No.', 'Added By', 'Role', 'Updated', 'Remarks', 'Status'],
                            rows: [
                              ['MC-B-00012', 'Masjid E Mamoor', 'Not Installed', 'Anna Nagar', 'Chennai', 'Tamilnadu', 'India', '+91 98888 82222', 'Abdul', 'Executive', '2 hrs ago', 'Registration document is pending for verification.', 'Active'],
                              ['MC-B-00013', 'Masjid E Mamoor', 'Online', 'Anna Nagar', 'Chennai', 'Tamilnadu', 'India', '+91 98888 82222', 'Abdul', 'Executive', '2 hrs ago', 'Registration document is pending for verification.', 'Inactive'],
                              ['MC-B-00014', 'Masjid E Mamoor', 'Online', 'Anna Nagar', 'Chennai', 'Tamilnadu', 'India', '+91 98888 82222', 'Abdul', 'Executive', '2 hrs ago', 'Registration document is pending for verification.', 'Active'],
                            ],
                          ),
                        ]

                        // TAB 7: ACTIVITY & REMARKS (Figma Screenshot 1)
                        else if (_selectedTabIndex == 7) ...[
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
                                            {'title': 'Distributor requested additional Digital Clock stock for Chennai region.', 'time': '23 Sep 2026 - 10:30 AM'},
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
                                            {'text': 'Digital Clock MC-0032 successfully synchronized.', 'time': '05 Oct 2026 - 06:15 PM', 'author': 'Abdul Rahman'},
                                            {'text': 'New Masjid added — Masjid Al-Huda.', 'time': '05 Oct 2026 - 04:30 PM', 'author': 'Ibrahim Khan'},
                                            {'text': 'Clock installation completed at Masjid Bilal.', 'time': '23 Sep 2026 - 11:08 AM', 'author': 'Abdul Rahman'},
                                            {'text': 'Follow-up scheduled with Masjid Umar committee.', 'time': '20 Sep 2026 - 10:30 AM', 'author': 'Abdul Rahman'},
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

  Widget _buildOverviewBox1(Distributor dist) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Distributor Information', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoTile('Name', dist.name),
                    const SizedBox(height: 16),
                    _buildInfoTile('Mobile No.', dist.mobile),
                    const SizedBox(height: 16),
                    _buildInfoTile('Address', dist.addressLine1),
                    const SizedBox(height: 16),
                    _buildInfoTile('Country', dist.country),
                    const SizedBox(height: 16),
                    _buildInfoTile('Registration No.', dist.registrationNo),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoTile('Business Category', dist.businessName),
                    const SizedBox(height: 16),
                    _buildInfoTile('WhatsApp No.', dist.whatsapp),
                    const SizedBox(height: 16),
                    _buildInfoTile('Area', dist.area),
                    const SizedBox(height: 16),
                    _buildInfoTile('Pincode', dist.pincode),
                    const SizedBox(height: 16),
                    _buildInfoTile('GST Number', dist.gstNumber),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoTile('Onboarding Date', dist.agreementStart),
                    const SizedBox(height: 16),
                    _buildInfoTile('Email', dist.email),
                    const SizedBox(height: 16),
                    _buildInfoTile('City', dist.city),
                    const SizedBox(height: 16),
                    _buildInfoTile('State', dist.state),
                    const SizedBox(height: 16),
                    _buildInfoTile('PAN', dist.pan),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoTile('Contact Person', dist.contactPerson),
                    const SizedBox(height: 16),
                    _buildInfoTile('Business Type', 'Partnership'),
                    const SizedBox(height: 16),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewBox2(Distributor dist) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Distributor Agreement', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildInfoTile('Agreement Number', dist.agreementNo)),
              Expanded(child: _buildInfoTile('Agreement Type', dist.agreementType)),
              Expanded(child: _buildInfoTile('Agreement Start', dist.agreementStart)),
              Expanded(child: _buildInfoTile('Agreement End', dist.agreementEnd)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildInfoTile('Signed By Distributor', dist.signedByDistributor)),
              Expanded(child: _buildInfoTile('Signed By JAMAATHI', dist.signedByJamaath)),
              Expanded(child: _buildInfoTile('Agreement Document', 'ABC_Digital_Solutions_Agreement.pdf')),
              Expanded(child: _buildInfoTile('Agreement Status', dist.agreementStatus, valueColor: AppColors.success)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewBox3(Distributor dist) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bank Details', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildInfoTile('Account Holder Name', dist.accountHolder)),
              Expanded(child: _buildInfoTile('Bank Name', dist.bankName)),
              Expanded(child: _buildInfoTile('Account Number', dist.accountNumber)),
              Expanded(child: _buildInfoTile('Account Type', dist.accountType)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildInfoTile('Branch', dist.branch)),
              Expanded(child: _buildInfoTile('IFSC', dist.ifsc)),
              Expanded(child: _buildInfoTile('UPI ID', dist.upiId)),
              const Expanded(child: SizedBox.shrink()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableCard({
    required String title,
    String? addButtonLabel,
    required List<String> columns,
    required List<List<String>> rows,
    ValueChanged<List<String>>? onRowClick,
  }) {
    final isAllSel = rows.isNotEmpty && rows.every((r) => _selectedRowIds.contains(r.first));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Toolbar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                if (addButtonLabel != null) ...[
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
                      child: Text(addButtonLabel, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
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

          // Edge-to-Edge Heading Divider (#545455)
          const Divider(color: Color(0xFF545455), thickness: 1, height: 1),

          // Table Body
          LayoutBuilder(
            builder: (context, constraints) {
              final int numColumns = columns.length + 2; // Checkbox + Action
              const double horizontalMargin = 20.0;
              final double estimatedContentWidth = numColumns * 85.0;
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
                                _selectedRowIds.addAll(rows.map((r) => r.first));
                              } else {
                                _selectedRowIds.clear();
                              }
                            });
                          },
                        ),
                      ),
                      ...columns.map((c) => DataColumn(label: _buildHeaderCell(c))),
                      DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                    ],
                    rows: rows.map((r) {
                      final rowId = r.first;
                      final isSel = _selectedRowIds.contains(rowId);

                      return DataRow(
                        selected: isSel,
                        onSelectChanged: onRowClick != null ? (_) => onRowClick(r) : null,
                        cells: [
                          DataCell(
                            AppCheckbox(
                              value: isSel,
                              onChanged: (val) {
                                setState(() {
                                  if (val == true) {
                                    _selectedRowIds.add(rowId);
                                  } else {
                                    _selectedRowIds.remove(rowId);
                                  }
                                });
                              },
                            ),
                          ),
                          ...r.map((val) {
                            final norm = val.trim().toLowerCase();
                            final isStatus = norm == 'active' || norm == 'inactive' || norm == 'pending' || norm == 'partial' || norm == 'completed' || norm == 'online' || norm == 'offline' || norm == 'installed';

                            if (isStatus) {
                              return DataCell(StatusBadge(status: val));
                            }
                            final isLink = val.startsWith('ORD-') || val.startsWith('MC-') || val.startsWith('E00') || val.startsWith('M00');
                            return DataCell(
                              InkWell(
                                onTap: onRowClick != null ? () => onRowClick(r) : null,
                                child: Text(
                                  val,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isLink ? FontWeight.bold : FontWeight.normal,
                                    color: isLink ? AppColors.primary : AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            );
                          }),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                              onPressed: onRowClick != null ? () => onRowClick(r) : () {},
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

  Widget _buildCounterItem(String title, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 2),
        Text(title, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ],
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary);

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(Icons.unfold_more, size: 14, color: Color(0xFF94A3B8)),
        ],
      ],
    );
  }
}
