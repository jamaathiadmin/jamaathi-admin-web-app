import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/distributor_repository.dart';
import 'distributor_event.dart';
import 'distributor_state.dart';

class DistributorBloc extends Bloc<DistributorEvent, DistributorState> {
  final DistributorRepository repository;

  DistributorBloc({required this.repository}) : super(DistributorInitialState()) {
    on<LoadDistributorListEvent>(_onLoadDistributors);
    on<SelectDistributorDetailEvent>(_onSelectDistributorDetail);
    on<SaveDistributorEvent>(_onSaveDistributor);
    on<FilterDistributorsEvent>(_onFilterDistributors);
  }

  Future<void> _onLoadDistributors(
    LoadDistributorListEvent event,
    Emitter<DistributorState> emit,
  ) async {
    if (state is! DistributorLoadedState) {
      emit(DistributorLoadingState());
    }
    try {
      final list = await repository.getDistributors();
      final defaultDetail = list.isNotEmpty ? list.first : null;
      emit(DistributorLoadedState(
        distributors: list,
        selectedDistributor: defaultDetail,
      ));
    } catch (e) {
      emit(DistributorErrorState(e.toString()));
    }
  }

  Future<void> _onSelectDistributorDetail(
    SelectDistributorDetailEvent event,
    Emitter<DistributorState> emit,
  ) async {
    if (state is DistributorLoadedState) {
      final current = state as DistributorLoadedState;
      final selected = await repository.getDistributorById(event.distributorId);
      emit(current.copyWith(selectedDistributor: selected));
    }
  }

  Future<void> _onSaveDistributor(
    SaveDistributorEvent event,
    Emitter<DistributorState> emit,
  ) async {
    if (state is DistributorLoadedState) {
      await repository.saveDistributor(event.distributor);
      final list = await repository.getDistributors();
      emit((state as DistributorLoadedState).copyWith(
        distributors: list,
        selectedDistributor: event.distributor,
      ));
    }
  }

  void _onFilterDistributors(
    FilterDistributorsEvent event,
    Emitter<DistributorState> emit,
  ) {
    if (state is DistributorLoadedState) {
      final current = state as DistributorLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedLocation: event.location ?? current.selectedLocation,
        selectedStatus: event.status ?? current.selectedStatus,
      ));
    }
  }
}
