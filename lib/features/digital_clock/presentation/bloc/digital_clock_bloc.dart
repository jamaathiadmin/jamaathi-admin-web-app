import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/digital_clock_repository.dart';
import 'digital_clock_event.dart';
import 'digital_clock_state.dart';

class DigitalClockBloc extends Bloc<DigitalClockEvent, DigitalClockState> {
  final DigitalClockRepository repository;

  DigitalClockBloc({required this.repository}) : super(DigitalClockInitialState()) {
    on<LoadDigitalClockDataEvent>(_onLoadData);
    on<SelectClockDetailEvent>(_onSelectClock);
    on<SaveClockDeviceEvent>(_onSaveClock);
    on<FilterDigitalClocksEvent>(_onFilterClocks);
  }

  Future<void> _onLoadData(
    LoadDigitalClockDataEvent event,
    Emitter<DigitalClockState> emit,
  ) async {
    if (state is! DigitalClockLoadedState) {
      emit(DigitalClockLoadingState());
    }
    try {
      final production = await repository.getProductionClocks();
      final homeProduction = await repository.getHomeProductionClocks();
      final assigned = await repository.getAssignedClocks();
      final homeAssigned = await repository.getHomeAssignedClocks();
      final defaultDetail = production.isNotEmpty ? production.first : null;

      emit(DigitalClockLoadedState(
        productionClocks: production,
        homeProductionClocks: homeProduction,
        assignedClocks: assigned,
        homeAssignedClocks: homeAssigned,
        selectedClock: defaultDetail,
      ));
    } catch (e) {
      emit(DigitalClockErrorState(e.toString()));
    }
  }

  Future<void> _onSelectClock(
    SelectClockDetailEvent event,
    Emitter<DigitalClockState> emit,
  ) async {
    if (state is DigitalClockLoadedState) {
      final current = state as DigitalClockLoadedState;
      final selected = await repository.getClockById(event.deviceId);
      emit(current.copyWith(selectedClock: selected));
    }
  }

  Future<void> _onSaveClock(
    SaveClockDeviceEvent event,
    Emitter<DigitalClockState> emit,
  ) async {
    if (state is DigitalClockLoadedState) {
      await repository.saveClock(event.device);
      final production = await repository.getProductionClocks();
      final homeProduction = await repository.getHomeProductionClocks();
      emit((state as DigitalClockLoadedState).copyWith(
        productionClocks: production,
        homeProductionClocks: homeProduction,
        selectedClock: event.device,
      ));
    }
  }

  void _onFilterClocks(
    FilterDigitalClocksEvent event,
    Emitter<DigitalClockState> emit,
  ) {
    if (state is DigitalClockLoadedState) {
      final current = state as DigitalClockLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedLocation: event.location ?? current.selectedLocation,
        selectedStatus: event.status ?? current.selectedStatus,
      ));
    }
  }
}
