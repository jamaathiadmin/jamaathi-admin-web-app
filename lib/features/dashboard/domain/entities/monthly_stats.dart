import 'package:equatable/equatable.dart';

class MonthlyStats extends Equatable {
  final String month;
  final double series1;
  final double series2;
  final double series3;

  const MonthlyStats({
    required this.month,
    required this.series1,
    required this.series2,
    required this.series3,
  });

  @override
  List<Object?> get props => [month, series1, series2, series3];
}
