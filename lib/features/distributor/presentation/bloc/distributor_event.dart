import 'package:equatable/equatable.dart';
import '../../domain/entities/distributor.dart';

abstract class DistributorEvent extends Equatable {
  const DistributorEvent();

  @override
  List<Object?> get props => [];
}

class LoadDistributorListEvent extends DistributorEvent {}

class SelectDistributorDetailEvent extends DistributorEvent {
  final String distributorId;

  const SelectDistributorDetailEvent(this.distributorId);

  @override
  List<Object?> get props => [distributorId];
}

class SaveDistributorEvent extends DistributorEvent {
  final Distributor distributor;

  const SaveDistributorEvent(this.distributor);

  @override
  List<Object?> get props => [distributor];
}

class FilterDistributorsEvent extends DistributorEvent {
  final String? search;
  final String? location;
  final String? status;

  const FilterDistributorsEvent({this.search, this.location, this.status});

  @override
  List<Object?> get props => [search, location, status];
}
