import '../entities/masjid_report_item.dart';
import '../entities/executive_report_item.dart';

abstract class ReportsRepository {
  Future<List<MasjidReportItem>> getMasjidReportList();
  Future<List<ExecutiveReportItem>> getExecutiveReportList();
}
