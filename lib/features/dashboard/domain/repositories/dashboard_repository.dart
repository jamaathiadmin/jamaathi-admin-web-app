import '../entities/dashboard_metrics.dart';
import '../entities/activity_log.dart';
import '../entities/monthly_stats.dart';
import '../entities/masjid_record.dart';

abstract class DashboardRepository {
  Future<DashboardMetrics> getMetrics();
  Future<List<ActivityLog>> getActivityLogs();
  Future<List<MonthlyStats>> getMonthlyStats(int year);
  Future<List<MasjidRecord>> getMasjidRecords();
}
