import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/entities/dashboard_metrics.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository repository;

  DashboardBloc({required this.repository}) : super(DashboardInitialState()) {
    on<LoadDashboardDataEvent>(_onLoadDashboardData);
    on<FilterDashboardData>(_onFilterDashboardData);
    on<ResetDashboardFiltersEvent>(_onResetDashboardFilters);
    on<FilterChangedEvent>(_onFilterChanged);
    on<AddExecutiveSubmittedEvent>(_onAddExecutiveSubmitted);
  }

  Future<void> _onLoadDashboardData(
    LoadDashboardDataEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoadedState) {
      emit(DashboardLoadingState());
    }
    try {
      final metrics = await repository.getMetrics();
      final logs = await repository.getActivityLogs();
      final stats = await repository.getMonthlyStats(2026);
      final masjids = await repository.getMasjidRecords();

      emit(DashboardLoadedState(
        metrics: metrics,
        activityLogs: logs,
        monthlyStats: stats,
        masjidRecords: masjids,
      ));
    } catch (e) {
      emit(DashboardErrorState(e.toString()));
    }
  }

  void _onFilterDashboardData(
    FilterDashboardData event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoadedState) {
      final current = state as DashboardLoadedState;
      emit(current.copyWith(
        selectedDateRange: event.dateRange ?? current.selectedDateRange,
        selectedCountry: event.country ?? current.selectedCountry,
        selectedState: event.state ?? current.selectedState,
        selectedDistrict: event.district ?? current.selectedDistrict,
        selectedArea: event.area ?? current.selectedArea,
        selectedStatus: event.status ?? current.selectedStatus,
        searchQuery: event.search ?? current.searchQuery,
      ));
    }
  }

  void _onResetDashboardFilters(
    ResetDashboardFiltersEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoadedState) {
      final current = state as DashboardLoadedState;
      emit(current.copyWith(
        selectedDateRange: 'Dec 24 - Dec 31',
        selectedCountry: 'All Country',
        selectedState: 'All State',
        selectedDistrict: 'All District',
        selectedArea: 'All Area',
        selectedStatus: 'All Status',
        searchQuery: '',
      ));
    }
  }

  void _onFilterChanged(
    FilterChangedEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoadedState) {
      final current = state as DashboardLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedArea: event.location != null
            ? (event.location == 'All Locations' ? 'All Area' : event.location)
            : current.selectedArea,
        selectedStatus: event.status ?? current.selectedStatus,
      ));
    }
  }

  void _onAddExecutiveSubmitted(
    AddExecutiveSubmittedEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoadedState) {
      final current = state as DashboardLoadedState;
      final newMetrics = DashboardMetrics(
        totalMasjids: current.metrics.totalMasjids,
        totalExecutives: current.metrics.totalExecutives + 1,
        totalMasjidClocks: current.metrics.totalMasjidClocks,
        totalHomeClocks: current.metrics.totalHomeClocks,
      );
      emit(current.copyWith(metrics: newMetrics));
    }
  }
}
