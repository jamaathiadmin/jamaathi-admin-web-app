import 'package:equatable/equatable.dart';
import 'package:jamaathi_web/features/digital_clock/domain/entities/digital_clock_device.dart';

abstract class DigitalClockEvent extends Equatable {
  const DigitalClockEvent();

  @override
  List<Object?> get props => [];
}

class LoadDigitalClockDataEvent extends DigitalClockEvent {}

class SelectClockDetailEvent extends DigitalClockEvent {
  final String deviceId;

  const SelectClockDetailEvent(this.deviceId);

  @override
  List<Object?> get props => [deviceId];
}

class SaveClockDeviceEvent extends DigitalClockEvent {
  final DigitalClockDevice device;

  const SaveClockDeviceEvent(this.device);

  @override
  List<Object?> get props => [device];
}

class FilterDigitalClocksEvent extends DigitalClockEvent {
  final String? search;
  final String? location;
  final String? status;

  const FilterDigitalClocksEvent({this.search, this.location, this.status});

  @override
  List<Object?> get props => [search, location, status];
}
