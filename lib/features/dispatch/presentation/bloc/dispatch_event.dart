import 'package:equatable/equatable.dart';
import '../../domain/entities/dispatch_item.dart';

abstract class DispatchEvent extends Equatable {
  const DispatchEvent();

  @override
  List<Object?> get props => [];
}

class LoadDispatchListEvent extends DispatchEvent {}

class SaveDispatchEvent extends DispatchEvent {
  final DispatchItem dispatch;

  const SaveDispatchEvent(this.dispatch);

  @override
  List<Object?> get props => [dispatch];
}

class FilterDispatchesEvent extends DispatchEvent {
  final String? search;
  final String? location;
  final String? status;

  const FilterDispatchesEvent({this.search, this.location, this.status});

  @override
  List<Object?> get props => [search, location, status];
}
