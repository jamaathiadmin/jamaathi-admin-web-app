import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/dispatch_repository.dart';
import 'dispatch_event.dart';
import 'dispatch_state.dart';

class DispatchBloc extends Bloc<DispatchEvent, DispatchState> {
  final DispatchRepository repository;

  DispatchBloc({required this.repository}) : super(DispatchInitialState()) {
    on<LoadDispatchListEvent>(_onLoadDispatches);
    on<SaveDispatchEvent>(_onSaveDispatch);
    on<FilterDispatchesEvent>(_onFilterDispatches);
  }

  Future<void> _onLoadDispatches(
    LoadDispatchListEvent event,
    Emitter<DispatchState> emit,
  ) async {
    if (state is! DispatchLoadedState) {
      emit(DispatchLoadingState());
    }
    try {
      final list = await repository.getDispatches();
      emit(DispatchLoadedState(dispatches: list));
    } catch (e) {
      emit(DispatchErrorState(e.toString()));
    }
  }

  Future<void> _onSaveDispatch(
    SaveDispatchEvent event,
    Emitter<DispatchState> emit,
  ) async {
    if (state is DispatchLoadedState) {
      await repository.saveDispatch(event.dispatch);
      final list = await repository.getDispatches();
      emit((state as DispatchLoadedState).copyWith(dispatches: list));
    }
  }

  void _onFilterDispatches(
    FilterDispatchesEvent event,
    Emitter<DispatchState> emit,
  ) {
    if (state is DispatchLoadedState) {
      final current = state as DispatchLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedLocation: event.location ?? current.selectedLocation,
        selectedStatus: event.status ?? current.selectedStatus,
      ));
    }
  }
}
