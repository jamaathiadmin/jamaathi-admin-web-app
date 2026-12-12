import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_navigation.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../masjid/presentation/bloc/masjid_bloc.dart';
import '../../../masjid/presentation/bloc/masjid_event.dart';
import '../../../masjid/presentation/pages/masjid_detail_page.dart';
import '../../../executive/presentation/bloc/executive_bloc.dart';
import '../../../executive/presentation/bloc/executive_event.dart';
import '../../../executive/presentation/pages/executive_detail_page.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/sidebar.dart';
import '../widgets/header.dart';
import '../widgets/filter_toolbar.dart';
import '../widgets/kpi_cards.dart';
import '../widgets/activity_chart.dart';
import '../widgets/recent_activity_panel.dart';
import '../widgets/recent_added_table.dart';
import '../widgets/executive_dialog.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Overview';

  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(LoadDashboardDataEvent());
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _navigateToSidebarPage(String pageKey) {
    setState(() => _activePage = pageKey);
    AppNavigation.navigateTo(context, pageKey, currentPage: 'Overview');
  }

  void _openMasjidDetail(String id) {
    context.read<MasjidBloc>().add(SelectMasjidDetailEvent(id));
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const MasjidDetailPage()),
    );
  }

  void _openExecutiveDetail(String id) {
    context.read<ExecutiveBloc>().add(SelectExecutiveDetailEvent(id));
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ExecutiveDetailPage()),
    );
  }

  void _showAddExecutiveDialog() {
    ExecutiveDialog.showSidePanel(
      context: context,
      onSubmit: (exec) {
        context.read<DashboardBloc>().add(
              AddExecutiveSubmittedEvent(
                name: exec['name']!,
                email: exec['email']!,
                phone: exec['phone']!,
                location: exec['location']!,
              ),
            );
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
                  _navigateToSidebarPage(page);
                },
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: _activePage,
              onPageSelected: _navigateToSidebarPage,
              onLogout: _handleLogout,
            ),
          Expanded(
            child: Column(
              children: [
                Header(
                  title: 'Welcome back, Admin',
                  subtitle: DateFormatter.formatHeaderDate(),
                  onMenuPressed:
                      isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onSearchChanged: (q) {
                    context.read<DashboardBloc>().add(
                          FilterChangedEvent(search: q.trim()),
                        );
                  },
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<DashboardBloc, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoadingState) {
                        return ShimmerLoading.dashboardPlaceholder();
                      } else if (state is DashboardLoadedState) {
                        final filteredMasjids = state.masjidRecords.where((m) {
                          final matchesQuery = state.searchQuery.isEmpty ||
                              m.id.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
                              m.name.toLowerCase().contains(state.searchQuery.toLowerCase()) ||
                              m.location.toLowerCase().contains(state.searchQuery.toLowerCase());

                          final matchesLoc = state.selectedLocation == 'All Locations' ||
                              m.location.contains(state.selectedLocation);

                          final matchesStat = state.selectedStatus == 'All Status' ||
                              m.status.toLowerCase() == state.selectedStatus.toLowerCase();

                          return matchesQuery && matchesLoc && matchesStat;
                        }).toList();

                        final recentTableWidget = RecentAddedTable(
                          masjids: filteredMasjids,
                          onSelectMasjid: (m) => _openMasjidDetail(m.id),
                          onSearch: (q) {
                            context.read<DashboardBloc>().add(
                                  FilterChangedEvent(search: q.trim()),
                                );
                          },
                          onExport: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Exporting table records to CSV...'),
                              ),
                            );
                          },
                          onFilter: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Filter panel...'),
                              ),
                            );
                          },
                        );

                        return LayoutBuilder(
                          builder: (context, constraints) {
                            final canFitSingleScreen = isDesktop && constraints.maxHeight >= 650;

                            final contentColumn = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Filter Toolbar
                                FilterToolbar(
                                  selectedLocation: state.selectedLocation,
                                  selectedStatus: state.selectedStatus,
                                  onLocationChanged: (loc) {
                                    context.read<DashboardBloc>().add(
                                          FilterChangedEvent(location: loc),
                                        );
                                  },
                                  onStatusChanged: (st) {
                                    context.read<DashboardBloc>().add(
                                          FilterChangedEvent(status: st),
                                        );
                                  },
                                  onExecutiveIdSubmitted: _openExecutiveDetail,
                                  onAddExecutivePressed: _showAddExecutiveDialog,
                                ),
                                const SizedBox(height: 14),

                                // KPI Metric Cards
                                KpiCards(metrics: state.metrics),
                                const SizedBox(height: 14),

                                // Chart & Recent Activity
                                if (isDesktop)
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 65,
                                        child: ActivityChart(
                                          monthlyStats: state.monthlyStats,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        flex: 35,
                                        child: RecentActivityPanel(
                                          activityLogs: state.activityLogs,
                                          onViewAll: () {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Viewing activity logs...'),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  )
                                else ...[
                                  ActivityChart(monthlyStats: state.monthlyStats),
                                  const SizedBox(height: 14),
                                  RecentActivityPanel(
                                    activityLogs: state.activityLogs,
                                    onViewAll: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Viewing activity logs...'),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                                const SizedBox(height: 14),

                                // Data Table takes remaining space if fit, or fixed 380 height if scrolling
                                if (canFitSingleScreen)
                                  Expanded(child: recentTableWidget)
                                else
                                  SizedBox(height: 380, child: recentTableWidget),
                              ],
                            );

                            return RefreshIndicator(
                              color: AppColors.primary,
                              onRefresh: () async {
                                context.read<DashboardBloc>().add(LoadDashboardDataEvent());
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: canFitSingleScreen
                                    ? contentColumn
                                    : SingleChildScrollView(
                                        physics: const AlwaysScrollableScrollPhysics(),
                                        child: contentColumn,
                                      ),
                              ),
                            );
                          },
                        );
                      } else if (state is DashboardErrorState) {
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
}
