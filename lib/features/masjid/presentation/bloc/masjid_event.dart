import 'package:equatable/equatable.dart';

abstract class MasjidEvent extends Equatable {
  const MasjidEvent();

  @override
  List<Object?> get props => [];
}

class LoadMasjidListEvent extends MasjidEvent {}

class SelectMasjidDetailEvent extends MasjidEvent {
  final String masjidId;

  const SelectMasjidDetailEvent(this.masjidId);

  @override
  List<Object?> get props => [masjidId];
}

class AddCommitteeMemberEvent extends MasjidEvent {
  final String masjidId;
  final String name;
  final String role;
  final String mobile;

  const AddCommitteeMemberEvent({
    required this.masjidId,
    required this.name,
    required this.role,
    required this.mobile,
  });

  @override
  List<Object?> get props => [masjidId, name, role, mobile];
}

class DeleteCommitteeMemberEvent extends MasjidEvent {
  final String masjidId;
  final int sNo;

  const DeleteCommitteeMemberEvent({
    required this.masjidId,
    required this.sNo,
  });

  @override
  List<Object?> get props => [masjidId, sNo];
}

class FilterMasjidsEvent extends MasjidEvent {
  final String? search;
  final String? country;
  final String? state;
  final String? district;
  final String? area;
  final String? status;

  const FilterMasjidsEvent({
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
