import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/masjid_repository.dart';
import 'masjid_event.dart';
import 'masjid_state.dart';

class MasjidBloc extends Bloc<MasjidEvent, MasjidState> {
  final MasjidRepository repository;

  MasjidBloc({required this.repository}) : super(MasjidInitialState()) {
    on<LoadMasjidListEvent>(_onLoadMasjidList);
    on<SelectMasjidDetailEvent>(_onSelectMasjidDetail);
    on<AddCommitteeMemberEvent>(_onAddCommitteeMember);
    on<DeleteCommitteeMemberEvent>(_onDeleteCommitteeMember);
    on<FilterMasjidsEvent>(_onFilterMasjids);
  }

  Future<void> _onLoadMasjidList(
    LoadMasjidListEvent event,
    Emitter<MasjidState> emit,
  ) async {
    if (state is! MasjidLoadedState) {
      emit(MasjidLoadingState());
    }
    try {
      final list = await repository.getMasjids();
      final defaultDetail = list.isNotEmpty ? list.first : null;
      emit(MasjidLoadedState(
        masjids: list,
        selectedMasjid: defaultDetail,
      ));
    } catch (e) {
      emit(MasjidErrorState(e.toString()));
    }
  }

  Future<void> _onSelectMasjidDetail(
    SelectMasjidDetailEvent event,
    Emitter<MasjidState> emit,
  ) async {
    if (state is MasjidLoadedState) {
      final current = state as MasjidLoadedState;
      final selected = await repository.getMasjidById(event.masjidId);
      emit(current.copyWith(selectedMasjid: selected));
    }
  }

  Future<void> _onAddCommitteeMember(
    AddCommitteeMemberEvent event,
    Emitter<MasjidState> emit,
  ) async {
    if (state is MasjidLoadedState) {
      await repository.addCommitteeMember(event.masjidId, event.name, event.role, event.mobile);
      final updatedList = await repository.getMasjids();
      final updatedDetail = await repository.getMasjidById(event.masjidId);
      emit((state as MasjidLoadedState).copyWith(
        masjids: updatedList,
        selectedMasjid: updatedDetail,
      ));
    }
  }

  Future<void> _onDeleteCommitteeMember(
    DeleteCommitteeMemberEvent event,
    Emitter<MasjidState> emit,
  ) async {
    if (state is MasjidLoadedState) {
      await repository.deleteCommitteeMember(event.masjidId, event.sNo);
      final updatedList = await repository.getMasjids();
      final updatedDetail = await repository.getMasjidById(event.masjidId);
      emit((state as MasjidLoadedState).copyWith(
        masjids: updatedList,
        selectedMasjid: updatedDetail,
      ));
    }
  }

  void _onFilterMasjids(
    FilterMasjidsEvent event,
    Emitter<MasjidState> emit,
  ) {
    if (state is MasjidLoadedState) {
      final current = state as MasjidLoadedState;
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
