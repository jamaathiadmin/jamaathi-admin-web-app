import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/executive_repository.dart';
import 'executive_event.dart';
import 'executive_state.dart';

class ExecutiveBloc extends Bloc<ExecutiveEvent, ExecutiveState> {
  final ExecutiveRepository repository;

  ExecutiveBloc({required this.repository}) : super(ExecutiveInitialState()) {
    on<LoadExecutiveListEvent>(_onLoadExecutiveList);
    on<SelectExecutiveDetailEvent>(_onSelectExecutiveDetail);
    on<SaveExecutiveEvent>(_onSaveExecutive);
    on<DeleteExecutiveEvent>(_onDeleteExecutive);
    on<FilterExecutivesEvent>(_onFilterExecutives);
  }

  Future<void> _onLoadExecutiveList(
    LoadExecutiveListEvent event,
    Emitter<ExecutiveState> emit,
  ) async {
    if (state is! ExecutiveLoadedState) {
      emit(ExecutiveLoadingState());
    }
    try {
      final list = await repository.getExecutives();
      final defaultDetail = list.isNotEmpty ? list.first : null;
      emit(ExecutiveLoadedState(
        executives: list,
        selectedExecutive: defaultDetail,
      ));
    } catch (e) {
      emit(ExecutiveErrorState(e.toString()));
    }
  }

  Future<void> _onSelectExecutiveDetail(
    SelectExecutiveDetailEvent event,
    Emitter<ExecutiveState> emit,
  ) async {
    if (state is ExecutiveLoadedState) {
      final current = state as ExecutiveLoadedState;
      final selected = await repository.getExecutiveById(event.executiveId);
      emit(current.copyWith(selectedExecutive: selected));
    }
  }

  Future<void> _onSaveExecutive(
    SaveExecutiveEvent event,
    Emitter<ExecutiveState> emit,
  ) async {
    if (state is ExecutiveLoadedState) {
      await repository.saveExecutive(event.executive);
      final list = await repository.getExecutives();
      emit((state as ExecutiveLoadedState).copyWith(
        executives: list,
        selectedExecutive: event.executive,
      ));
    }
  }

  Future<void> _onDeleteExecutive(
    DeleteExecutiveEvent event,
    Emitter<ExecutiveState> emit,
  ) async {
    if (state is ExecutiveLoadedState) {
      await repository.deleteExecutive(event.id);
      final list = await repository.getExecutives();
      emit((state as ExecutiveLoadedState).copyWith(executives: list));
    }
  }

  void _onFilterExecutives(
    FilterExecutivesEvent event,
    Emitter<ExecutiveState> emit,
  ) {
    if (state is ExecutiveLoadedState) {
      final current = state as ExecutiveLoadedState;
      emit(current.copyWith(
        searchQuery: event.search ?? current.searchQuery,
        selectedCountry: event.country ?? current.selectedCountry,
        selectedState: event.state ?? current.selectedState,
        selectedDistrict: event.district ?? current.selectedDistrict,
        selectedArea: event.area ?? current.selectedArea,
        selectedStatus: event.status ?? current.selectedStatus,
      ));
    }
  }
}
