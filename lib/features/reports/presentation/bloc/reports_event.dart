import 'package:equatable/equatable.dart';

abstract class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMasjidReportEvent extends ReportsEvent {}

class LoadExecutiveReportEvent extends ReportsEvent {}

class FilterMasjidReportEvent extends ReportsEvent {
  final String? search;
  final String? country;
  final String? state;
  final String? district;
  final String? area;
  final String? status;

  const FilterMasjidReportEvent({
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

class FilterExecutiveReportEvent extends ReportsEvent {
  final String? search;
  final String? country;
  final String? state;
  final String? district;
  final String? area;
  final String? status;

  const FilterExecutiveReportEvent({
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
