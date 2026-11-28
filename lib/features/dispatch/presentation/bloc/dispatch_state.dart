import 'package:equatable/equatable.dart';
import '../../domain/entities/dispatch_item.dart';

abstract class DispatchState extends Equatable {
  const DispatchState();

  @override
  List<Object?> get props => [];
}

class DispatchInitialState extends DispatchState {}

class DispatchLoadingState extends DispatchState {}

class DispatchLoadedState extends DispatchState {
  final List<DispatchItem> dispatches;
  final String searchQuery;
  final String selectedLocation;
  final String selectedStatus;

  const DispatchLoadedState({
    required this.dispatches,
    this.searchQuery = '',
    this.selectedLocation = 'All Locations',
    this.selectedStatus = 'All Status',
  });

  DispatchLoadedState copyWith({
    List<DispatchItem>? dispatches,
    String? searchQuery,
    String? selectedLocation,
    String? selectedStatus,
  }) {
    return DispatchLoadedState(
      dispatches: dispatches ?? this.dispatches,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
        dispatches,
        searchQuery,
        selectedLocation,
        selectedStatus,
      ];
}

class DispatchErrorState extends DispatchState {
  final String message;

  const DispatchErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
