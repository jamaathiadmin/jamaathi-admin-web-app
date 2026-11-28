import 'package:equatable/equatable.dart';
import '../../domain/entities/digital_clock_device.dart';

abstract class DigitalClockState extends Equatable {
  const DigitalClockState();

  @override
  List<Object?> get props => [];
}

class DigitalClockInitialState extends DigitalClockState {}

class DigitalClockLoadingState extends DigitalClockState {}

class DigitalClockLoadedState extends DigitalClockState {
  final List<DigitalClockDevice> productionClocks;
  final List<DigitalClockDevice> homeProductionClocks;
  final List<DigitalClockDevice> assignedClocks;
  final List<DigitalClockDevice> homeAssignedClocks;
  final DigitalClockDevice? selectedClock;
  final String searchQuery;
  final String selectedLocation;
  final String selectedStatus;

  const DigitalClockLoadedState({
    this.productionClocks = const <DigitalClockDevice>[],
    this.homeProductionClocks = const <DigitalClockDevice>[],
    this.assignedClocks = const <DigitalClockDevice>[],
    this.homeAssignedClocks = const <DigitalClockDevice>[],
    this.selectedClock,
    this.searchQuery = '',
    this.selectedLocation = 'All Locations',
    this.selectedStatus = 'All Status',
  });

  DigitalClockLoadedState copyWith({
    List<DigitalClockDevice>? productionClocks,
    List<DigitalClockDevice>? homeProductionClocks,
    List<DigitalClockDevice>? assignedClocks,
    List<DigitalClockDevice>? homeAssignedClocks,
    DigitalClockDevice? selectedClock,
    String? searchQuery,
    String? selectedLocation,
    String? selectedStatus,
  }) {
    return DigitalClockLoadedState(
      productionClocks: productionClocks ?? this.productionClocks,
      homeProductionClocks: homeProductionClocks ?? this.homeProductionClocks,
      assignedClocks: assignedClocks ?? this.assignedClocks,
      homeAssignedClocks: homeAssignedClocks ?? this.homeAssignedClocks,
      selectedClock: selectedClock ?? this.selectedClock,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        productionClocks,
        homeProductionClocks,
        assignedClocks,
        homeAssignedClocks,
        selectedClock,
        searchQuery,
        selectedLocation,
        selectedStatus,
      ];
}

class DigitalClockErrorState extends DigitalClockState {
  final String message;

  const DigitalClockErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
