import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/entities/dashboard_metrics.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository repository;

  DashboardBloc({required this.repository}) : super(DashboardInitialState()) {
    on<LoadDashboardDataEvent>(_onLoadDashboardData);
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

  void _onFilterChanged(
    FilterChangedEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoadedState) {
      final current = state as DashboardLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedLocation: event.location ?? current.selectedLocation,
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
