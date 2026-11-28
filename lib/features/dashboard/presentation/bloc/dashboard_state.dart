import 'package:equatable/equatable.dart';
import '../../domain/entities/dashboard_metrics.dart';
import '../../domain/entities/activity_log.dart';
import '../../domain/entities/monthly_stats.dart';
import '../../domain/entities/masjid_record.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitialState extends DashboardState {}

class DashboardLoadingState extends DashboardState {}

class DashboardLoadedState extends DashboardState {
  final DashboardMetrics metrics;
  final List<ActivityLog> activityLogs;
  final List<MonthlyStats> monthlyStats;
  final List<MasjidRecord> masjidRecords;
  final String searchQuery;
  final String selectedLocation;
  final String selectedStatus;

  const DashboardLoadedState({
    required this.metrics,
    required this.activityLogs,
    required this.monthlyStats,
    required this.masjidRecords,
    this.searchQuery = '',
    this.selectedLocation = 'All Locations',
    this.selectedStatus = 'All Status',
  });

  DashboardLoadedState copyWith({
    DashboardMetrics? metrics,
    List<ActivityLog>? activityLogs,
    List<MonthlyStats>? monthlyStats,
    List<MasjidRecord>? masjidRecords,
    String? searchQuery,
    String? selectedLocation,
    String? selectedStatus,
  }) {
    return DashboardLoadedState(
      metrics: metrics ?? this.metrics,
      activityLogs: activityLogs ?? this.activityLogs,
      monthlyStats: monthlyStats ?? this.monthlyStats,
      masjidRecords: masjidRecords ?? this.masjidRecords,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        metrics,
        activityLogs,
        monthlyStats,
        masjidRecords,
        searchQuery,
        selectedLocation,
        selectedStatus,
      ];
}

class DashboardErrorState extends DashboardState {
  final String message;

  const DashboardErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
