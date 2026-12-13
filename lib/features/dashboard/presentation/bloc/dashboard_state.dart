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
  final String selectedDateRange;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;

  const DashboardLoadedState({
    required this.metrics,
    required this.activityLogs,
    required this.monthlyStats,
    required this.masjidRecords,
    this.searchQuery = '',
    this.selectedDateRange = 'Dec 24 - Dec 31',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
  });

  bool get isFilterActive =>
      selectedDateRange != 'Dec 24 - Dec 31' ||
      selectedCountry != 'All Country' ||
      selectedState != 'All State' ||
      selectedDistrict != 'All District' ||
      selectedArea != 'All Area' ||
      selectedStatus != 'All Status' ||
      searchQuery.isNotEmpty;

  // Backward compatibility alias for location
  String get selectedLocation => selectedArea == 'All Area' ? 'All Locations' : selectedArea;

  DashboardLoadedState copyWith({
    DashboardMetrics? metrics,
    List<ActivityLog>? activityLogs,
    List<MonthlyStats>? monthlyStats,
    List<MasjidRecord>? masjidRecords,
    String? searchQuery,
    String? selectedDateRange,
    String? selectedCountry,
    String? selectedState,
    String? selectedDistrict,
    String? selectedArea,
    String? selectedStatus,
  }) {
    return DashboardLoadedState(
      metrics: metrics ?? this.metrics,
      activityLogs: activityLogs ?? this.activityLogs,
      monthlyStats: monthlyStats ?? this.monthlyStats,
      masjidRecords: masjidRecords ?? this.masjidRecords,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedDateRange: selectedDateRange ?? this.selectedDateRange,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: selectedState ?? this.selectedState,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedArea: selectedArea ?? this.selectedArea,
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
        selectedDateRange,
        selectedCountry,
        selectedState,
        selectedDistrict,
        selectedArea,
        selectedStatus,
      ];
}

class DashboardErrorState extends DashboardState {
  final String message;

  const DashboardErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
