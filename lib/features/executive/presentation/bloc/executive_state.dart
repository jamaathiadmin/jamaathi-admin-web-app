import 'package:equatable/equatable.dart';
import '../../domain/entities/executive_detail.dart';

abstract class ExecutiveState extends Equatable {
  const ExecutiveState();

  @override
  List<Object?> get props => [];
}

class ExecutiveInitialState extends ExecutiveState {}

class ExecutiveLoadingState extends ExecutiveState {}

class ExecutiveLoadedState extends ExecutiveState {
  final List<ExecutiveDetail> executives;
  final ExecutiveDetail? selectedExecutive;
  final String searchQuery;
  final String selectedCountry;
  final String selectedState;
  final String selectedDistrict;
  final String selectedArea;
  final String selectedStatus;

  const ExecutiveLoadedState({
    required this.executives,
    this.selectedExecutive,
    this.searchQuery = '',
    this.selectedCountry = 'All Country',
    this.selectedState = 'All State',
    this.selectedDistrict = 'All District',
    this.selectedArea = 'All Area',
    this.selectedStatus = 'All Status',
  });

  ExecutiveLoadedState copyWith({
    List<ExecutiveDetail>? executives,
    ExecutiveDetail? selectedExecutive,
    String? searchQuery,
    String? selectedCountry,
    String? selectedState,
    String? selectedDistrict,
    String? selectedArea,
    String? selectedStatus,
  }) {
    return ExecutiveLoadedState(
      executives: executives ?? this.executives,
      selectedExecutive: selectedExecutive ?? this.selectedExecutive,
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
        executives,
        selectedExecutive,
        searchQuery,
        selectedCountry,
        selectedState,
        selectedDistrict,
        selectedArea,
        selectedStatus,
      ];
}

class ExecutiveErrorState extends ExecutiveState {
  final String message;

  const ExecutiveErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
