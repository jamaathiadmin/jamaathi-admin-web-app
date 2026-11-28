import 'package:equatable/equatable.dart';
import '../../domain/entities/executive_detail.dart';

abstract class ExecutiveEvent extends Equatable {
  const ExecutiveEvent();

  @override
  List<Object?> get props => [];
}

class LoadExecutiveListEvent extends ExecutiveEvent {}

class SelectExecutiveDetailEvent extends ExecutiveEvent {
  final String executiveId;

  const SelectExecutiveDetailEvent(this.executiveId);

  @override
  List<Object?> get props => [executiveId];
}

class SaveExecutiveEvent extends ExecutiveEvent {
  final ExecutiveDetail executive;

  const SaveExecutiveEvent(this.executive);

  @override
  List<Object?> get props => [executive];
}

class DeleteExecutiveEvent extends ExecutiveEvent {
  final String id;

  const DeleteExecutiveEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class FilterExecutivesEvent extends ExecutiveEvent {
  final String? search;
  final String? country;
  final String? state;
  final String? district;
  final String? area;
  final String? status;

  const FilterExecutivesEvent({
    this.search,
    this.country,
    this.state,
    this.district,
    this.area,
    this.status,
  });

  @override
  List<Object?> get props => [search, country, state, district, area, status];
}
