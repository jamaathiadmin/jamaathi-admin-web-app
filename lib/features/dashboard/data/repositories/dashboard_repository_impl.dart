import '../../domain/entities/dashboard_metrics.dart';
import '../../domain/entities/activity_log.dart';
import '../../domain/entities/monthly_stats.dart';
import '../../domain/entities/masjid_record.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<DashboardMetrics> getMetrics() async {
    return const DashboardMetrics(
      totalMasjids: 1248,
      totalExecutives: 36,
      totalMasjidClocks: 856,
      totalHomeClocks: 120,
    );
  }

  @override
  Future<List<ActivityLog>> getActivityLogs() async {
    return const [
      ActivityLog(
        title: 'MC0032 device is offline',
        description: 'Masjid Clock MC0032 at Masjid Noor, Chennai has been offline for 30 minutes.',
        timeAgo: '16m ago',
        isError: true,
      ),
      ActivityLog(
        title: 'Prayer time sync failed',
        description: 'Masjid Clock MC0087 failed to sync the updated prayer timings from JAMAATH.',
        timeAgo: '24m ago',
        isError: true,
      ),
      ActivityLog(
        title: 'MC0018 is back online',
        description: 'Masjid Clock MC0018 at Masjid Umar is now connected and synchronized.',
        timeAgo: '32m ago',
        isError: false,
      ),
      ActivityLog(
        title: 'Prayer time updated successfully',
        description: 'Masjid Bilal updated Isha from 8:45 PM to 9:00 PM.',
        timeAgo: '45m ago',
        isError: false,
      ),
      ActivityLog(
        title: 'Prayer time sync failed',
        description: 'Masjid Clock MC0045 network timeout.',
        timeAgo: '1h ago',
        isError: true,
      ),
    ];
  }

  @override
  Future<List<MonthlyStats>> getMonthlyStats(int year) async {
    return const [
      MonthlyStats(month: 'JAN', series1: 100, series2: 80, series3: 40),
      MonthlyStats(month: 'FEB', series1: 120, series2: 110, series3: 60),
      MonthlyStats(month: 'MAR', series1: 190, series2: 220, series3: 130),
      MonthlyStats(month: 'APR', series1: 145, series2: 130, series3: 90),
      MonthlyStats(month: 'MAY', series1: 130, series2: 120, series3: 85),
      MonthlyStats(month: 'JUN', series1: 110, series2: 95, series3: 70),
      MonthlyStats(month: 'JUL', series1: 150, series2: 140, series3: 100),
      MonthlyStats(month: 'AUG', series1: 140, series2: 135, series3: 90),
      MonthlyStats(month: 'SEP', series1: 160, series2: 150, series3: 110),
      MonthlyStats(month: 'OCT', series1: 145, series2: 130, series3: 95),
      MonthlyStats(month: 'NOV', series1: 130, series2: 120, series3: 80),
      MonthlyStats(month: 'DEC', series1: 155, series2: 140, series3: 105),
    ];
  }

  @override
  Future<List<MasjidRecord>> getMasjidRecords() async {
    return const [
      MasjidRecord(id: 'MC00126', name: 'Masjid E Mamoor', location: 'Anna Nagar, Chennai', contact: '+91 98888 88333', clockStatus: '-', addedBy: 'Abdul - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00125', name: 'Jamia Masjid', location: 'Royapettah, Chennai', contact: '+91 98888 88333', clockStatus: 'Online', addedBy: 'Rahman - Executive', status: 'Inactive'),
      MasjidRecord(id: 'MC00128', name: 'Masjid Rahman', location: 'Royapettah, Chennai', contact: '+91 98888 88333', clockStatus: 'Offline', addedBy: 'Admin', status: 'Active'),
      MasjidRecord(id: 'MC00127', name: 'Jamia Masjid', location: 'Velachery, Chennai', contact: '+91 98888 88333', clockStatus: 'Offline', addedBy: 'Admin', status: 'Active'),
      MasjidRecord(id: 'MC00116', name: 'Jamia Masjid', location: 'Velachery, Chennai', contact: '+91 98888 88333', clockStatus: 'Online', addedBy: 'Abdul - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00129', name: 'Masjid Al-Noor', location: 'Triplicane, Chennai', contact: '+91 98888 77111', clockStatus: 'Online', addedBy: 'Syed - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00130', name: 'Masjid Taqwa', location: 'T. Nagar, Chennai', contact: '+91 98888 77222', clockStatus: 'Offline', addedBy: 'Abdul - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00131', name: 'Masjid Umar', location: 'Mylapore, Chennai', contact: '+91 98888 77333', clockStatus: 'Online', addedBy: 'Admin', status: 'Active'),
      MasjidRecord(id: 'MC00132', name: 'Masjid Bilal', location: 'Adyar, Chennai', contact: '+91 98888 77444', clockStatus: 'Online', addedBy: 'Rahman - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00133', name: 'Masjid Quba', location: 'Guindy, Chennai', contact: '+91 98888 77555', clockStatus: '-', addedBy: 'Admin', status: 'Inactive'),
      MasjidRecord(id: 'MC00134', name: 'Masjid Salam', location: 'Tambaram, Chennai', contact: '+91 98888 77666', clockStatus: 'Online', addedBy: 'Abdul - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00135', name: 'Masjid Huda', location: 'Perambur, Chennai', contact: '+91 98888 77777', clockStatus: 'Offline', addedBy: 'Rahman - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00136', name: 'Masjid Usman', location: 'Anna Nagar, Chennai', contact: '+91 98888 77888', clockStatus: 'Online', addedBy: 'Admin', status: 'Active'),
      MasjidRecord(id: 'MC00137', name: 'Masjid Ibrahim', location: 'Royapettah, Chennai', contact: '+91 98888 77999', clockStatus: '-', addedBy: 'Abdul - Executive', status: 'Active'),
      MasjidRecord(id: 'MC00138', name: 'Jamia Masjid 2', location: 'Velachery, Chennai', contact: '+91 98888 88000', clockStatus: 'Online', addedBy: 'Syed - Executive', status: 'Active'),
    ];
  }
}
