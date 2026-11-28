import 'package:equatable/equatable.dart';

class DashboardMetrics extends Equatable {
  final int totalMasjids;
  final int totalExecutives;
  final int totalMasjidClocks;
  final int totalHomeClocks;

  const DashboardMetrics({
    required this.totalMasjids,
    required this.totalExecutives,
    required this.totalMasjidClocks,
    required this.totalHomeClocks,
  });

  @override
  List<Object?> get props => [
        totalMasjids,
        totalExecutives,
        totalMasjidClocks,
        totalHomeClocks,
      ];
}
