import 'package:equatable/equatable.dart';
import '../../domain/entities/distributor.dart';

abstract class DistributorState extends Equatable {
  const DistributorState();

  @override
  List<Object?> get props => [];
}

class DistributorInitialState extends DistributorState {}

class DistributorLoadingState extends DistributorState {}

class DistributorLoadedState extends DistributorState {
  final List<Distributor> distributors;
  final Distributor? selectedDistributor;
  final String searchQuery;
  final String selectedLocation;
  final String selectedStatus;

  const DistributorLoadedState({
    required this.distributors,
    this.selectedDistributor,
    this.searchQuery = '',
    this.selectedLocation = 'All Locations',
    this.selectedStatus = 'All Status',
  });

  DistributorLoadedState copyWith({
    List<Distributor>? distributors,
    Distributor? selectedDistributor,
    String? searchQuery,
    String? selectedLocation,
    String? selectedStatus,
  }) {
    return DistributorLoadedState(
      distributors: distributors ?? this.distributors,
      selectedDistributor: selectedDistributor ?? this.selectedDistributor,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        distributors,
        selectedDistributor,
        searchQuery,
        selectedLocation,
        selectedStatus,
      ];
}

class DistributorErrorState extends DistributorState {
  final String message;

  const DistributorErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
