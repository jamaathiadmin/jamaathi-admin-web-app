import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_navigation.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../bloc/digital_clock_bloc.dart';
import '../bloc/digital_clock_event.dart';
import '../bloc/digital_clock_state.dart';
import 'clock_detail_page.dart';
import 'assign_device_page.dart';

class ClockManagementPage extends StatefulWidget {
  final String category;

  const ClockManagementPage({
    super.key,
    this.category = 'Masjid',
  });

  @override
  State<ClockManagementPage> createState() => _ClockManagementPageState();
}

class _ClockManagementPageState extends State<ClockManagementPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late String _activePage;
  final Set<String> _selectedIds = {};

  bool get isHome => widget.category.contains('Home');

  @override
  void initState() {
    super.initState();
    _activePage = isHome ? 'Home Clock Management' : 'Masjid Clock Management';
    context.read<DigitalClockBloc>().add(LoadDigitalClockDataEvent());
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _navigateToPage(String pageKey) {
    final current = _activePage;
    if (pageKey != current) {
      AppNavigation.navigateTo(context, pageKey, currentPage: current);
    }
  }

  void _openClockDetail(String deviceId) {
    context.read<DigitalClockBloc>().add(SelectClockDetailEvent(deviceId));
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ClockDetailPage(
          activePage: isHome ? 'Home Clock Management' : 'Masjid Clock Management',
        ),
      ),
    );
  }

  void _openAssignDevicePage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => AssignDevicePage(category: widget.category)),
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
                onPageSelected: (page) {
                  _navigateToPage(page);
                  Navigator.of(context).pop();
                },
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: _activePage,
              onPageSelected: _navigateToPage,
              onLogout: _handleLogout,
            ),
          Expanded(
            child: BlocBuilder<DigitalClockBloc, DigitalClockState>(
              builder: (context, state) {
                if (state is DigitalClockLoadingState) {
                  return ShimmerLoading.managementPagePlaceholder();
                } else if (state is DigitalClockLoadedState) {
                  final rawList = isHome ? state.homeAssignedClocks : state.assignedClocks;
                  final filtered = rawList.where((c) {
                    final q = state.searchQuery.toLowerCase();
                    return q.isEmpty ||
                        c.deviceId.toLowerCase().contains(q) ||
                        (c.masjidName ?? '').toLowerCase().contains(q) ||
                        (c.location ?? '').toLowerCase().contains(q);
                  }).toList();

                  final isAllSelected = filtered.isNotEmpty &&
                      filtered.every((c) => _selectedIds.contains(c.deviceId));

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isHome ? 'Home Clock Management' : 'Masjid Clock Management',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isHome
                                      ? 'Manage JAMAATHI prayer clocks installed in homes.'
                                      : 'Manage JAMAATHI prayer clocks installed in masjids.',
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
                              height: 34,
                              child: TextField(
                                onChanged: (q) {
                                  context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(search: q.trim()));
                                },
                                style: const TextStyle(fontSize: 12),
                                decoration: InputDecoration(
                                  hintText: 'Search anything...',
                                  hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(9),
                                    child: SvgPicture.asset(AppAssets.search, width: 14, height: 14),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(color: AppColors.border),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: UnconstrainedBox(
                                child: SvgPicture.asset(
                                  AppAssets.notification,
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const CircleAvatar(
                              radius: 17,
                              backgroundColor: AppColors.primaryLight,
                              child: Icon(Icons.person, size: 18, color: AppColors.primary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Filter Bar
                        _buildFilterBar(state),
                        const SizedBox(height: 14),

                        // KPI Cards Grid
                        _buildKpiCards(),
                        const SizedBox(height: 14),

                        // Table List Container
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Toolbar
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                child: Row(
                                  children: [
                                    Text(
                                      isHome ? 'Home Clock Assigned List' : 'Masjid Clock Assigned List',
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                    ),
                                    const Spacer(),
                                    SizedBox(
                                      width: 180,
                                      height: 32,
                                      child: TextField(
                                        onChanged: (q) {
                                          context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(search: q.trim()));
                                        },
                                        style: const TextStyle(fontSize: 12),
                                        decoration: InputDecoration(
                                          hintText: 'Search...',
                                          hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                          prefixIcon: Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: SvgPicture.asset(AppAssets.search, width: 14, height: 14),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: const BorderSide(color: AppColors.border),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    SizedBox(
                                      height: 32,
                                      child: OutlinedButton(
                                        onPressed: () {},
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.primary,
                                          side: const BorderSide(color: AppColors.primary, width: 1.2),
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                        ),
                                        child: const Text('EXPORT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      width: 32,
                                      height: 32,
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        icon: SvgPicture.asset(AppAssets.filter, width: 32, height: 32),
                                        onPressed: () {},
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Heading Divider (#545455)
                              const Divider(color: Color(0xFF545455), thickness: 1, height: 1),

                              // Dynamic DataTable
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  const int numColumns = 10;
                                  const double horizontalMargin = 16.0;
                                  const double estimatedContentWidth = 850.0;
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
                                        headingRowHeight: 40,
                                        dataRowMinHeight: 44,
                                        dataRowMaxHeight: 48,
                                        headingRowColor: WidgetStateProperty.all(Colors.white),
                                        columns: [
                                          DataColumn(
                                            label: AppCheckbox(
                                              value: isAllSelected,
                                              onChanged: (val) {
                                                setState(() {
                                                  if (val == true) {
                                                    _selectedIds.addAll(filtered.map((c) => c.deviceId));
                                                  } else {
                                                    _selectedIds.clear();
                                                  }
                                                });
                                              },
                                            ),
                                          ),
                                          DataColumn(label: _buildHeaderCell('Device ID')),
                                          DataColumn(label: _buildHeaderCell(isHome ? 'Home ID' : 'Masjid ID')),
                                          DataColumn(label: _buildHeaderCell(isHome ? 'Assigned Home' : 'Assigned Masjid')),
                                          DataColumn(label: _buildHeaderCell('Location')),
                                          DataColumn(label: _buildHeaderCell('Distributor')),
                                          DataColumn(label: _buildHeaderCell('Executive')),
                                          DataColumn(label: _buildHeaderCell('Connection')),
                                          DataColumn(label: _buildHeaderCell('Status')),
                                          DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                                        ],
                                        rows: filtered.map((c) {
                                          final isSel = _selectedIds.contains(c.deviceId);
                                          final isOnline = c.connection == 'Online';

                                          return DataRow(
                                            selected: isSel,
                                            cells: [
                                              DataCell(
                                                AppCheckbox(
                                                  value: isSel,
                                                  onChanged: (val) {
                                                    setState(() {
                                                      if (val == true) {
                                                        _selectedIds.add(c.deviceId);
                                                      } else {
                                                        _selectedIds.remove(c.deviceId);
                                                      }
                                                    });
                                                  },
                                                ),
                                              ),
                                              DataCell(
                                                InkWell(
                                                  onTap: () => _openClockDetail(c.deviceId),
                                                  child: Text(
                                                    c.deviceId,
                                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primary),
                                                  ),
                                                ),
                                              ),
                                              DataCell(Text(c.masjidId ?? '-', style: const TextStyle(fontSize: 12))),
                                              DataCell(Text(c.masjidName ?? '-', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                                              DataCell(Text(c.location ?? '-', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                                              DataCell(Text(c.distributor ?? '-', style: const TextStyle(fontSize: 12))),
                                              DataCell(Text(c.executive ?? '-', style: const TextStyle(fontSize: 12))),
                                              DataCell(
                                                Text(
                                                  c.connection ?? '-',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: isOnline ? AppColors.success : AppColors.error,
                                                  ),
                                                ),
                                              ),
                                              DataCell(StatusBadge(status: c.status)),
                                              DataCell(
                                                IconButton(
                                                  icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                                                  onPressed: () => _openClockDetail(c.deviceId),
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
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                child: Row(
                                  children: [
                                    const Text('Show rows:', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
                                      child: const Text('10 items', style: TextStyle(fontSize: 12)),
                                    ),
                                    const Spacer(),
                                    IconButton(icon: const Icon(Icons.chevron_left, size: 18), onPressed: () {}),
                                    ...[1, 2, 3].map((p) => Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 2),
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: p == 1 ? AppColors.primary : Colors.transparent,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text('$p', style: TextStyle(color: p == 1 ? Colors.white : AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold)),
                                    )),
                                    const Text(' ... 50 '),
                                    IconButton(icon: const Icon(Icons.chevron_right, size: 18), onPressed: () {}),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
                } else if (state is DigitalClockErrorState) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar(DigitalClockLoadedState state) {
    final locations = ['All Locations', 'Anna Nagar, Chennai', 'Royapettah, Chennai'];
    final statuses = ['All Status', 'Active', 'Inactive'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppAssets.calendar, width: 13, height: 13),
                  const SizedBox(width: 6),
                  const Text('Dec 24 - Dec 31', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
                ],
              ),
            ),
            _buildDropdownChip(locations, state.selectedLocation, (v) {
              context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(location: v));
            }),
            _buildDropdownChip(statuses, state.selectedStatus, (v) {
              context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(status: v));
            }),
          ],
        ),
        Row(
          children: [
            SizedBox(
              height: 32,
              child: ElevatedButton(
                onPressed: _openAssignDevicePage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('+ ASSIGN CLOCK', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 32,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary, width: 1.2),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('EXPORT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdownChip(List<String> items, String selected, ValueChanged<String> onChanged) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.contains(selected) ? selected : items.first,
          icon: Padding(
            padding: const EdgeInsets.only(left: 4),
            child: SvgPicture.asset(AppAssets.chevronDown, width: 10, height: 10),
          ),
          style: const TextStyle(fontSize: 11, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
          items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
        ),
      ),
    );
  }

  Widget _buildKpiCards() {
    final items = [
      _KpiData(isHome ? 'Active Home Clocks' : 'Active Masjid Clocks', '500', '+12%', true, AppAssets.digitalClock),
      _KpiData('Inactive Clocks', '12', '+12%', true, AppAssets.inactiveIcon),
      _KpiData('Stock in Hand', '120', '+12%', true, AppAssets.distributors),
      _KpiData('Installation Pending', '20', '-08%', false, AppAssets.notification),
    ];

    return Row(
      children: items.map((item) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Container(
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
                      colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item.title, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item.value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: item.isPositive ? AppColors.successLight : AppColors.errorLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(item.change, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: item.isPositive ? AppColors.success : AppColors.error)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      )).toList(),
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary);

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(Icons.unfold_more, size: 13, color: Color(0xFF94A3B8)),
        ],
      ],
    );
  }
}

class _KpiData {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final String assetPath;

  _KpiData(this.title, this.value, this.change, this.isPositive, this.assetPath);
}
