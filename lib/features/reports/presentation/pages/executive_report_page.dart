import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_navigation.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../../dashboard/presentation/widgets/header.dart';
import '../../../dashboard/presentation/widgets/executive_dialog.dart';
import '../bloc/reports_bloc.dart';
import '../bloc/reports_event.dart';
import '../bloc/reports_state.dart';
import '../widgets/executive_report_kpi_cards.dart';
import '../widgets/executive_report_table_list.dart';

class ExecutiveReportPage extends StatefulWidget {
  const ExecutiveReportPage({super.key});

  @override
  State<ExecutiveReportPage> createState() => _ExecutiveReportPageState();
}

class _ExecutiveReportPageState extends State<ExecutiveReportPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Executive Report';

  @override
  void initState() {
    super.initState();
    context.read<ReportsBloc>().add(LoadExecutiveReportEvent());
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _navigateToPage(String pageKey) {
    setState(() => _activePage = pageKey);
    AppNavigation.navigateTo(context, pageKey, currentPage: 'Executive Report');
  }

  void _showAddExecutiveDialog() {
    ExecutiveDialog.showSidePanel(
      context: context,
      onSubmit: (exec) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Executive ${exec['name']} added successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 850;
    final headerDate = DateFormatter.formatHeaderDate();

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
                  title: 'Executive Report',
                  subtitle: headerDate,
                  onMenuPressed: isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onSearchChanged: (q) {
                    context.read<ReportsBloc>().add(FilterExecutiveReportEvent(search: q.trim()));
                  },
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<ReportsBloc, ReportsState>(
                    builder: (context, state) {
                      if (state is ReportsLoadingState) {
                        return ShimmerLoading.managementPagePlaceholder();
                      } else if (state is ExecutiveReportLoadedState) {
                        final filtered = state.executiveReports.where((e) {
                          final q = state.searchQuery.toLowerCase();
                          return q.isEmpty ||
                              e.executiveId.toLowerCase().contains(q) ||
                              e.executiveName.toLowerCase().contains(q) ||
                              e.assignedArea.toLowerCase().contains(q) ||
                              e.city.toLowerCase().contains(q);
                        }).toList();

                        return SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Filter Bar (Figma Screenshot 2)
                              _buildFilterBar(state),
                              const SizedBox(height: 20),

                              // KPI Cards Grid
                              const ExecutiveReportKpiCards(),
                              const SizedBox(height: 20),

                              // Table List
                              ExecutiveReportTableList(
                                reports: filtered,
                                onSearch: (q) {
                                  context.read<ReportsBloc>().add(FilterExecutiveReportEvent(search: q.trim()));
                                },
                                onExport: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Exporting Executive Report CSV...')),
                                  );
                                },
                              ),
                              const SizedBox(height: 32),
                            ],
                          ),
                        );
                      } else if (state is ReportsErrorState) {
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

  Widget _buildFilterBar(ExecutiveReportLoadedState state) {
    final countries = ['All Country', 'India'];
    final states = ['All State', 'Tamilnadu'];
    final districts = ['All District', 'Chennai'];
    final areas = ['All Area', 'Anna Nagar', 'Royapettah', 'T Nagar', 'Mylapore'];
    final statuses = ['All Status', 'Active', 'Inactive'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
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
            _buildDropdownChip(countries, state.selectedCountry, (v) {
              context.read<ReportsBloc>().add(FilterExecutiveReportEvent(country: v));
            }),
            _buildDropdownChip(states, state.selectedState, (v) {
              context.read<ReportsBloc>().add(FilterExecutiveReportEvent(state: v));
            }),
            _buildDropdownChip(districts, state.selectedDistrict, (v) {
              context.read<ReportsBloc>().add(FilterExecutiveReportEvent(district: v));
            }),
            _buildDropdownChip(areas, state.selectedArea, (v) {
              context.read<ReportsBloc>().add(FilterExecutiveReportEvent(area: v));
            }),
            _buildDropdownChip(statuses, state.selectedStatus, (v) {
              context.read<ReportsBloc>().add(FilterExecutiveReportEvent(status: v));
            }),
          ],
        ),
        SizedBox(
          height: 34,
          child: ElevatedButton(
            onPressed: _showAddExecutiveDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            child: const Text('+ ADD EXECUTIVE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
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
}
