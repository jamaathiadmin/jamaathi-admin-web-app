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
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../../dashboard/presentation/widgets/header.dart';
import '../bloc/digital_clock_bloc.dart';
import '../bloc/digital_clock_event.dart';
import '../bloc/digital_clock_state.dart';
import 'clock_detail_page.dart';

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
    final current = _activePage;
    if (pageKey != current) {
      AppNavigation.navigateTo(context, pageKey, currentPage: current);
    }
  }

  void _openAssignDevicePage() {
    AppNavigation.navigateTo(
      context,
      isHome ? 'Assign Home Device' : 'Assign Masjid Device',
      currentPage: _activePage,
    );
  }

  void _openClockDetailPage(String deviceId) {
    context.read<DigitalClockBloc>().add(SelectClockDetailEvent(deviceId));
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ClockDetailPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 850;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: isDesktop
          ? null
          : Drawer(
              width: 210,
              child: Sidebar(
                width: 210,
                activePage: _activePage,
                onPageSelected: (page) {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                  _navigateToPage(page);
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
            child: Column(
              children: [
                Header(
                  title: isHome ? 'Home Clock Management' : 'Masjid Clock Management',
                  subtitle: isHome
                      ? 'Manage JAMAATHI prayer clocks installed in homes.'
                      : 'Manage JAMAATHI prayer clocks installed in masjids.',
                  onMenuPressed: isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onSearchChanged: (q) {
                    context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(search: q.trim()));
                  },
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

                        final tableWidget = Container(
                          clipBehavior: Clip.antiAlias,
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
                                      style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                    ),
                                    const Spacer(),
                                    SizedBox(
                                      width: 180,
                                      height: 32,
                                      child: TextField(
                                        onChanged: (q) {
                                          context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(search: q.trim()));
                                        },
                                        style: const TextStyle(fontSize: 11),
                                        decoration: InputDecoration(
                                          hintText: 'Search...',
                                          hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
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
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      height: 30,
                                      child: OutlinedButton(
                                        onPressed: () {},
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.primary,
                                          side: const BorderSide(color: AppColors.primary, width: 1.5),
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                        ),
                                        child: const Text('EXPORT', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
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

                              const Divider(color: AppColors.border, thickness: 1, height: 1),

                              // Table Scroll Area
                              Expanded(
                                child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      return SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        physics: const BouncingScrollPhysics(),
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(minWidth: constraints.maxWidth < 850 ? 850 : constraints.maxWidth),
                                          child: DataTable(
                                            showCheckboxColumn: false,
                                            horizontalMargin: 16,
                                            columnSpacing: 20,
                                            headingRowHeight: 34,
                                            dataRowMinHeight: 38,
                                            dataRowMaxHeight: 38,
                                            headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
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
                                              final deviceIdText = isHome ? c.deviceId.replaceAll('MC', 'HM') : c.deviceId;
                                              final masjidIdText = isHome ? (c.masjidId ?? '').replaceAll('M0', 'HO0') : (c.masjidId ?? 'M000124');
                                              final masjidNameText = isHome ? 'Home Clock #${c.deviceId.split('-').last}' : (c.masjidName ?? 'Masjid Noor');

                                              return DataRow(
                                                selected: isSel,
                                                onSelectChanged: (_) => _openClockDetailPage(c.deviceId),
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
                                                      onTap: () => _openClockDetailPage(c.deviceId),
                                                      child: Text(
                                                        deviceIdText,
                                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.primary),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(Text(masjidIdText, style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                                                  DataCell(
                                                    InkWell(
                                                      onTap: () => _openClockDetailPage(c.deviceId),
                                                      child: Text(masjidNameText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                                                    ),
                                                  ),
                                                  DataCell(Text(c.location ?? 'Anna Nagar, Chennai', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
                                                  DataCell(Text(c.distributor ?? 'ABC Digital', style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                                                  DataCell(Text(c.executive ?? 'Abdul Rahman', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
                                                  DataCell(_buildConnectionBadge(c.connection ?? 'Online')),
                                                  DataCell(StatusBadge(status: c.status)),
                                                  DataCell(
                                                    IconButton(
                                                      icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary, size: 18),
                                                      onPressed: () => _openClockDetailPage(c.deviceId),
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
                                ),
                              ),
                              const Divider(color: AppColors.border, height: 1),

                              // Pagination Bar
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                child: Row(
                                  children: [
                                    const Text('Show rows:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.border)),
                                      child: const Text('10 items', style: TextStyle(fontSize: 11)),
                                    ),
                                    const Spacer(),
                                    IconButton(padding: EdgeInsets.zero, constraints: const BoxConstraints(), icon: const Icon(Icons.chevron_left, size: 18), onPressed: () {}),
                                    ...[1, 2, 3].map((p) => Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 3),
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: p == 1 ? AppColors.primary : Colors.transparent,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text('$p', style: TextStyle(color: p == 1 ? Colors.white : AppColors.textPrimary, fontSize: 11, fontWeight: FontWeight.bold)),
                                    )),
                                    const Text(' ... 50 ', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                    IconButton(padding: EdgeInsets.zero, constraints: const BoxConstraints(), icon: const Icon(Icons.chevron_right, size: 18), onPressed: () {}),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );

                        return RefreshIndicator(
                          color: AppColors.primary,
                          onRefresh: () async {
                            context.read<DigitalClockBloc>().add(LoadDigitalClockDataEvent());
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: isDesktop
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildFilterBar(state),
                                      const SizedBox(height: 16),
                                      _buildKpiCards(),
                                      const SizedBox(height: 16),
                                      Expanded(
                                        child: tableWidget,
                                      ),
                                    ],
                                  )
                                : SingleChildScrollView(
                                    physics: const AlwaysScrollableScrollPhysics(),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _buildFilterBar(state),
                                        const SizedBox(height: 16),
                                        _buildKpiCards(),
                                        const SizedBox(height: 16),
                                        SizedBox(
                                          height: 480,
                                          child: tableWidget,
                                        ),
                                        const SizedBox(height: 24),
                                      ],
                                    ),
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
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppAssets.calendar, width: 14, height: 14),
                      const SizedBox(width: 6),
                      const Text('Dec 24 - Dec 31', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buildDropdownChip(locations, state.selectedLocation, (v) {
                  context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(location: v));
                }),
                const SizedBox(width: 8),
                _buildDropdownChip(statuses, state.selectedStatus, (v) {
                  context.read<DigitalClockBloc>().add(FilterDigitalClocksEvent(status: v));
                }),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 34,
          child: ElevatedButton(
            onPressed: _openAssignDevicePage,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            child: const Text('+ ASSIGN CLOCK', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownChip(List<String> items, String selected, ValueChanged<String> onChanged) {
    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 10),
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
            child: SvgPicture.asset(AppAssets.chevronDown, width: 12, height: 12),
          ),
          style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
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
                      colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item.title, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 1),
                      Text(item.value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: item.isPositive ? AppColors.successBg : AppColors.errorBg,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(item.change, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: item.isPositive ? AppColors.successText : AppColors.errorText)),
                ),
              ],
            ),
          ),
        ),
      )).toList(),
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary);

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

  Widget _buildConnectionBadge(String status) {
    if (status == 'Online') {
      return const Text('Online', style: TextStyle(color: AppColors.successText, fontSize: 11, fontWeight: FontWeight.w600));
    } else if (status == 'Offline') {
      return const Text('Offline', style: TextStyle(color: AppColors.errorText, fontSize: 11, fontWeight: FontWeight.w600));
    }
    return const Text('-', style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.bold));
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
