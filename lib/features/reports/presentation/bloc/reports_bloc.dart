import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/reports_repository.dart';
import 'reports_event.dart';
import 'reports_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final ReportsRepository repository;

  ReportsBloc({required this.repository}) : super(ReportsInitialState()) {
    on<LoadMasjidReportEvent>(_onLoadMasjidReport);
    on<LoadExecutiveReportEvent>(_onLoadExecutiveReport);
    on<FilterMasjidReportEvent>(_onFilterMasjidReport);
    on<FilterExecutiveReportEvent>(_onFilterExecutiveReport);
  }

  Future<void> _onLoadMasjidReport(
    LoadMasjidReportEvent event,
    Emitter<ReportsState> emit,
  ) async {
    emit(ReportsLoadingState());
    try {
      final reports = await repository.getMasjidReportList();
      emit(MasjidReportLoadedState(masjidReports: reports));
    } catch (e) {
      emit(ReportsErrorState(e.toString()));
    }
  }

  Future<void> _onLoadExecutiveReport(
    LoadExecutiveReportEvent event,
    Emitter<ReportsState> emit,
  ) async {
    emit(ReportsLoadingState());
    try {
      final reports = await repository.getExecutiveReportList();
      emit(ExecutiveReportLoadedState(executiveReports: reports));
    } catch (e) {
      emit(ReportsErrorState(e.toString()));
    }
  }

  void _onFilterMasjidReport(
    FilterMasjidReportEvent event,
    Emitter<ReportsState> emit,
  ) {
    if (state is MasjidReportLoadedState) {
      final current = state as MasjidReportLoadedState;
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

  void _onFilterExecutiveReport(
    FilterExecutiveReportEvent event,
    Emitter<ReportsState> emit,
  ) {
    if (state is ExecutiveReportLoadedState) {
      final current = state as ExecutiveReportLoadedState;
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
