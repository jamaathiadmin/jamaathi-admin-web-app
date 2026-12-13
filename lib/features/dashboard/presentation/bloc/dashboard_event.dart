import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class LoadDashboardDataEvent extends DashboardEvent {}

class FilterDashboardData extends DashboardEvent {
  final String? dateRange;
  final String? country;
  final String? state;
  final String? district;
  final String? area;
  final String? status;
  final String? search;

  const FilterDashboardData({
    this.dateRange,
    this.country,
    this.state,
    this.district,
    this.area,
    this.status,
    this.search,
  });

  @override
  List<Object?> get props => [dateRange, country, state, district, area, status, search];
}

class ResetDashboardFiltersEvent extends DashboardEvent {}

class FilterChangedEvent extends DashboardEvent {
  final String? search;
  final String? location;
  final String? status;

  const FilterChangedEvent({this.search, this.location, this.status});

  @override
  List<Object?> get props => [search, location, status];
}

class AddExecutiveSubmittedEvent extends DashboardEvent {
  final String name;
  final String email;
  final String phone;
  final String location;

  const AddExecutiveSubmittedEvent({
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
  });

  @override
  List<Object?> get props => [name, email, phone, location];
}
