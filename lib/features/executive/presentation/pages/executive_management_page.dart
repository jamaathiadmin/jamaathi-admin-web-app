import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_navigation.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../../dashboard/presentation/widgets/header.dart';
import '../bloc/executive_bloc.dart';
import '../bloc/executive_event.dart';
import '../bloc/executive_state.dart';
import '../widgets/executive_kpi_cards.dart';
import '../widgets/executive_table_list.dart';
import '../widgets/executive_id_entry_field.dart';
import 'executive_detail_page.dart';

class ExecutiveManagementPage extends StatefulWidget {
  const ExecutiveManagementPage({super.key});

  @override
  State<ExecutiveManagementPage> createState() => _ExecutiveManagementPageState();
}

class _ExecutiveManagementPageState extends State<ExecutiveManagementPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _activePage = 'Executive';

  @override
  void initState() {
    super.initState();
    context.read<ExecutiveBloc>().add(LoadExecutiveListEvent());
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
    setState(() => _activePage = pageKey);
    AppNavigation.navigateTo(context, pageKey, currentPage: 'Executive');
  }

  void _openExecutiveDetail(String id) {
    context.read<ExecutiveBloc>().add(SelectExecutiveDetailEvent(id));
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ExecutiveDetailPage()),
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
                  title: 'Executive',
                  subtitle: 'Manage sales executives, assigned masjids, field visits and follow-ups.',
                  onMenuPressed: isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onSearchChanged: (q) {
                    context.read<ExecutiveBloc>().add(FilterExecutivesEvent(search: q.trim()));
                  },
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: BlocBuilder<ExecutiveBloc, ExecutiveState>(
                    builder: (context, state) {
                      if (state is ExecutiveLoadingState) {
                        return ShimmerLoading.managementPagePlaceholder();
                      } else if (state is ExecutiveLoadedState) {
                        final filtered = state.executives.where((e) {
                          final q = state.searchQuery.toLowerCase();
                          final matchesSearch = q.isEmpty ||
                              e.id.toLowerCase().contains(q) ||
                              e.name.toLowerCase().contains(q) ||
                              e.area.toLowerCase().contains(q) ||
                              e.city.toLowerCase().contains(q);

                          return matchesSearch;
                        }).toList();

                        final executiveTableWidget = ExecutiveTableList(
                          executives: filtered,
                          onSelectExecutive: _openExecutiveDetail,
                          onSearch: (q) {
                            context.read<ExecutiveBloc>().add(FilterExecutivesEvent(search: q.trim()));
                          },
                          onExport: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Exporting Executive list CSV...')),
                            );
                          },
                        );

                        return LayoutBuilder(
                          builder: (context, constraints) {
                            final canFitSingleScreen = isDesktop && constraints.maxHeight >= 500;

                            final contentColumn = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildFilterBar(state),
                                const SizedBox(height: 14),
                                const ExecutiveKpiCards(),
                                const SizedBox(height: 14),
                                if (canFitSingleScreen)
                                  Expanded(child: executiveTableWidget)
                                else
                                  SizedBox(height: 480, child: executiveTableWidget),
                              ],
                            );

                            return RefreshIndicator(
                              color: AppColors.primary,
                              onRefresh: () async {
                                context.read<ExecutiveBloc>().add(LoadExecutiveListEvent());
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

  Widget _buildFilterBar(ExecutiveLoadedState state) {
    final countries = ['All Country', 'India'];
    final states = ['All State', 'Tamilnadu'];
    final districts = ['All District', 'Chennai'];
    final areas = ['All Area', 'Anna Nagar', 'Royapettah', 'T Nagar', 'Mylapore'];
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
                _buildFilterChip('Dec 24 - Dec 31', iconAsset: AppAssets.calendar),
                const SizedBox(width: 8),
                _buildDropdownChip(countries, state.selectedCountry, (v) {
                  context.read<ExecutiveBloc>().add(FilterExecutivesEvent(country: v));
                }),
                const SizedBox(width: 8),
                _buildDropdownChip(states, state.selectedState, (v) {
                  context.read<ExecutiveBloc>().add(FilterExecutivesEvent(state: v));
                }),
                const SizedBox(width: 8),
                _buildDropdownChip(districts, state.selectedDistrict, (v) {
                  context.read<ExecutiveBloc>().add(FilterExecutivesEvent(district: v));
                }),
                const SizedBox(width: 8),
                _buildDropdownChip(areas, state.selectedArea, (v) {
                  context.read<ExecutiveBloc>().add(FilterExecutivesEvent(area: v));
                }),
                const SizedBox(width: 8),
                _buildDropdownChip(statuses, state.selectedStatus, (v) {
                  context.read<ExecutiveBloc>().add(FilterExecutivesEvent(status: v));
                }),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        ExecutiveIdEntryField(
          onSubmitted: (execId) => _openExecutiveDetail(execId),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, {String? iconAsset}) {
    return Container(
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
          if (iconAsset != null) ...[
            SvgPicture.asset(iconAsset, width: 14, height: 14),
            const SizedBox(width: 6),
          ],
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
        ],
      ),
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
