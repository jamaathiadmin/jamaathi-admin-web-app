import 'package:equatable/equatable.dart';
import '../../domain/entities/masjid_report_item.dart';
import '../../domain/entities/executive_report_item.dart';

abstract class ReportsState extends Equatable {
  const ReportsState();

  @override
  List<Object?> get props => [];
}

class ReportsInitialState extends ReportsState {}

class ReportsLoadingState extends ReportsState {}

class MasjidReportLoadedState extends ReportsState {
  final List<MasjidReportItem> masjidReports;
  final String searchQuery;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;

  const MasjidReportLoadedState({
    required this.masjidReports,
    this.searchQuery = '',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
  });

  MasjidReportLoadedState copyWith({
    List<MasjidReportItem>? masjidReports,
    String? searchQuery,
    String? selectedCountry,
    String? selectedState,
    String? selectedDistrict,
    String? selectedArea,
    String? selectedStatus,
  }) {
    return MasjidReportLoadedState(
      masjidReports: masjidReports ?? this.masjidReports,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: selectedState ?? this.selectedState,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedArea: selectedArea ?? this.selectedArea,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        masjidReports,
        searchQuery,
        selectedCountry,
        selectedState,
        selectedDistrict,
        selectedArea,
        selectedStatus,
      ];
}

class ExecutiveReportLoadedState extends ReportsState {
  final List<ExecutiveReportItem> executiveReports;
  final String searchQuery;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;

  const ExecutiveReportLoadedState({
    required this.executiveReports,
    this.searchQuery = '',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
  });

  ExecutiveReportLoadedState copyWith({
    List<ExecutiveReportItem>? executiveReports,
    String? searchQuery,
    String? selectedCountry,
    String? selectedState,
    String? selectedDistrict,
    String? selectedArea,
    String? selectedStatus,
  }) {
    return ExecutiveReportLoadedState(
      executiveReports: executiveReports ?? this.executiveReports,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: selectedState ?? this.selectedState,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedArea: selectedArea ?? this.selectedArea,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        executiveReports,
        searchQuery,
        selectedCountry,
        selectedState,
        selectedDistrict,
        selectedArea,
        selectedStatus,
      ];
}

class ReportsErrorState extends ReportsState {
  final String message;

  const ReportsErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
