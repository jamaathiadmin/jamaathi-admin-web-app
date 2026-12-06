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
import '../bloc/reports_bloc.dart';
import '../bloc/reports_event.dart';
import '../bloc/reports_state.dart';
import '../widgets/masjid_report_kpi_cards.dart';
import '../widgets/masjid_report_table_list.dart';

class MasjidReportPage extends StatefulWidget {
  const MasjidReportPage({super.key});

  @override
  State<MasjidReportPage> createState() => _MasjidReportPageState();
}

class _MasjidReportPageState extends State<MasjidReportPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Masjid Report';

  @override
  void initState() {
    super.initState();
    context.read<ReportsBloc>().add(LoadMasjidReportEvent());
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _navigateToPage(String pageKey) {
    setState(() => _activePage = pageKey);
    AppNavigation.navigateTo(context, pageKey, currentPage: 'Masjid Report');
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
                  title: 'Masjid Report',
                  subtitle: headerDate,
                  onMenuPressed: isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onSearchChanged: (q) {
                    context.read<ReportsBloc>().add(FilterMasjidReportEvent(search: q.trim()));
                  },
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<ReportsBloc, ReportsState>(
                    builder: (context, state) {
                      if (state is ReportsLoadingState) {
                        return ShimmerLoading.managementPagePlaceholder();
                      } else if (state is MasjidReportLoadedState) {
                        final filtered = state.masjidReports.where((m) {
                          final q = state.searchQuery.toLowerCase();
                          return q.isEmpty ||
                              m.masjidId.toLowerCase().contains(q) ||
                              m.masjidName.toLowerCase().contains(q) ||
                              m.area.toLowerCase().contains(q) ||
                              m.city.toLowerCase().contains(q);
                        }).toList();

                        return SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Filter Bar
                              _buildFilterBar(state),
                              const SizedBox(height: 20),

                              // KPI Cards Grid (Figma Screenshot 1)
                              const MasjidReportKpiCards(),
                              const SizedBox(height: 20),

                              // Table List
                              MasjidReportTableList(
                                reports: filtered,
                                onSearch: (q) {
                                  context.read<ReportsBloc>().add(FilterMasjidReportEvent(search: q.trim()));
                                },
                                onExport: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Exporting Masjid Report CSV...')),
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

  Widget _buildFilterBar(MasjidReportLoadedState state) {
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
              context.read<ReportsBloc>().add(FilterMasjidReportEvent(country: v));
            }),
            _buildDropdownChip(states, state.selectedState, (v) {
              context.read<ReportsBloc>().add(FilterMasjidReportEvent(state: v));
            }),
            _buildDropdownChip(districts, state.selectedDistrict, (v) {
              context.read<ReportsBloc>().add(FilterMasjidReportEvent(district: v));
            }),
            _buildDropdownChip(areas, state.selectedArea, (v) {
              context.read<ReportsBloc>().add(FilterMasjidReportEvent(area: v));
            }),
            _buildDropdownChip(statuses, state.selectedStatus, (v) {
              context.read<ReportsBloc>().add(FilterMasjidReportEvent(status: v));
            }),
          ],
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
