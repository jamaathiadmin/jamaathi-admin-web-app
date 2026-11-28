import 'package:equatable/equatable.dart';

class PrayerTime extends Equatable {
  final String waqt;
  final String startEnd;

  const PrayerTime({
    required this.waqt,
    required this.startEnd,
  });

  @override
  List<Object?> get props => [waqt, startEnd];
}
