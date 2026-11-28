import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/utils/app_navigation.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../bloc/dispatch_bloc.dart';
import '../bloc/dispatch_event.dart';
import '../bloc/dispatch_state.dart';
import '../widgets/dispatch_kpi_cards.dart';
import '../widgets/dispatch_table_list.dart';
import 'new_dispatch_page.dart';

class DispatchManagementPage extends StatefulWidget {
  const DispatchManagementPage({super.key});

  @override
  State<DispatchManagementPage> createState() => _DispatchManagementPageState();
}

class _DispatchManagementPageState extends State<DispatchManagementPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final String _activePage = 'Dispatch Management';

  @override
  void initState() {
    super.initState();
    context.read<DispatchBloc>().add(LoadDispatchListEvent());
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

  void _openNewDispatchPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const NewDispatchPage()),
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
            child: BlocBuilder<DispatchBloc, DispatchState>(
              builder: (context, state) {
                if (state is DispatchLoadingState) {
                  return ShimmerLoading.managementPagePlaceholder();
                } else if (state is DispatchLoadedState) {
                  final filtered = state.dispatches.where((d) {
                    final q = state.searchQuery.toLowerCase();
                    return q.isEmpty ||
                        d.orderNo.toLowerCase().contains(q) ||
                        d.distributorId.toLowerCase().contains(q) ||
                        d.distributorName.toLowerCase().contains(q) ||
                        d.location.toLowerCase().contains(q);
                  }).toList();

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Section: Title (20px Bold 700), Subtitle (14px Regular 400) - NO Back Arrow!
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Dispatch Management',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Manage device dispatches to distributors.',
                                    style: TextStyle(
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
                                  onChanged: (q) {
                                    context.read<DispatchBloc>().add(FilterDispatchesEvent(search: q.trim()));
                                  },
                                  style: const TextStyle(fontSize: 13),
                                  decoration: InputDecoration(
                                    hintText: 'Search anything...',
                                    hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: SvgPicture.asset(AppAssets.search, width: 14, height: 14),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(6),
                                      borderSide: const BorderSide(color: AppColors.border),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: UnconstrainedBox(
                                  child: SvgPicture.asset(
                                    AppAssets.notification,
                                    width: 18,
                                    height: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const CircleAvatar(
                                radius: 18,
                                backgroundColor: AppColors.primaryLight,
                                child: Icon(Icons.person, size: 20, color: AppColors.primary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Filter Bar
                          _buildFilterBar(state),
                          const SizedBox(height: 16),

                          // KPI Cards Grid (Figma Screenshot 2)
                          const DispatchKpiCards(),
                          const SizedBox(height: 16),

                          // Dispatches Table List
                          DispatchTableList(
                            dispatches: filtered,
                            onSearch: (q) {
                              context.read<DispatchBloc>().add(FilterDispatchesEvent(search: q.trim()));
                            },
                            onExport: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Exporting Dispatches CSV...')),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  );
                } else if (state is DispatchErrorState) {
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

  Widget _buildFilterBar(DispatchLoadedState state) {
    final locations = ['All Locations', 'Chennai', 'Coimbatore', 'Bangalore', 'Hyderabad'];
    final statuses = ['All Status', 'Dispatched', 'Partially Dispatched'];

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
            _buildDropdownChip(locations, state.selectedLocation, (v) {
              context.read<DispatchBloc>().add(FilterDispatchesEvent(location: v));
            }),
            _buildDropdownChip(statuses, state.selectedStatus, (v) {
              context.read<DispatchBloc>().add(FilterDispatchesEvent(status: v));
            }),
          ],
        ),
        Row(
          children: [
            SizedBox(
              height: 34,
              child: ElevatedButton(
                onPressed: _openNewDispatchPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                child: const Text('+ NEW DISPATCH', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 10),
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
