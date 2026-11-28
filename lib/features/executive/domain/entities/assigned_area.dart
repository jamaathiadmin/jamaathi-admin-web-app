import 'package:equatable/equatable.dart';

class AssignedArea extends Equatable {
  final String areaName;
  final String pinCode;
  final String district;
  final String state;
  final String country;

  const AssignedArea({
    required this.areaName,
    required this.pinCode,
    required this.district,
    required this.state,
    required this.country,
  });

  @override
  List<Object?> get props => [areaName, pinCode, district, state, country];
}
