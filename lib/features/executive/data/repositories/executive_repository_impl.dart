import '../../domain/entities/executive_detail.dart';
import '../../domain/entities/assigned_area.dart';
import '../../domain/entities/executive_masjid_activity.dart';
import '../../domain/entities/executive_activity_log.dart';
import '../../domain/entities/executive_remark.dart';
import '../../domain/repositories/executive_repository.dart';

class ExecutiveRepositoryImpl implements ExecutiveRepository {
  final List<ExecutiveDetail> _executives = [
    ExecutiveDetail(
      id: 'E00015',
      name: 'Abdul Rahman',
      dob: '15 Aug 1995',
      gender: 'Male',
      mobile: '+91 98765 43210',
      whatsapp: '+91 98765 43210',
      email: 'abdul.rahman@jamaath.com',
      bloodGroup: 'O+',
      aadharNo: '4545 8484 4545 1515',
      panNo: 'AE0454544554',
      addressLine1: '24, 2nd Street',
      addressLine2: 'Anna Nagar West',
      pincode: '600040',
      area: 'Anna Nagar',
      city: 'Chennai',
      state: 'Tamil Nadu',
      country: 'India',
      designation: 'Sales Executive',
      department: 'Sales & Masjid Operations',
      employmentType: 'Full Time',
      joiningDate: '25 Sep 2026',
      reportingManager: 'Mohammed Ibrahim',
      status: 'Active',
      distributorId: 'DST-0812',
      distributorName: 'ABC Digital Solutions',
      distributorAssignedDate: '12 Jan 2025',
      isIndependent: false,
      assignedAreas: const [
        AssignedArea(areaName: 'Anna Nagar', pinCode: '600040', district: 'Chennai', state: 'Tamilnadu', country: 'India'),
        AssignedArea(areaName: 'Koyambedu', pinCode: '600107', district: 'Chennai', state: 'Tamilnadu', country: 'India'),
      ],
      masjidActivities: const [
        ExecutiveMasjidActivity(masjidId: 'MD00124', masjidName: 'Masjid E Mamoor', location: 'Anna Nagar, Chennai', contactNo: '+91 98888 82222', clockStatus: 'Interested', assignedDate: '22-09-2026', lastVisitDate: '23-09-2026', status: 'Pending'),
        ExecutiveMasjidActivity(masjidId: 'MD00125', masjidName: 'Jamia Masjid', location: 'Royapettah, Chennai', contactNo: '+91 98888 82222', clockStatus: 'Interested', assignedDate: '22-09-2026', lastVisitDate: '23-09-2026', status: 'Follow-up'),
        ExecutiveMasjidActivity(masjidId: 'MD00126', masjidName: 'Masjid Rahman', location: 'Royapettah, Chennai', contactNo: '+91 98888 82222', clockStatus: 'Not-Interested', assignedDate: '21-09-2026', lastVisitDate: '23-09-2026', status: 'Pending'),
        ExecutiveMasjidActivity(masjidId: 'MD00127', masjidName: 'Jamia Masjid', location: 'Royapettah, Chennai', contactNo: '+91 98888 82222', clockStatus: 'Installed', assignedDate: '10-09-2026', lastVisitDate: '-', status: 'Overdue'),
        ExecutiveMasjidActivity(masjidId: 'MD00116', masjidName: 'Jamia Masjid', location: 'Velachery, Chennai', contactNo: '+91 98888 82222', clockStatus: 'Offline', assignedDate: '18-09-2026', lastVisitDate: '18-09-2026', status: 'Completed'),
      ],
      activityLogs: const [
        ExecutiveActivityLog(title: 'Started visit at Masjid Noor', timestamp: '25 Sep 2026 - 10:30 AM'),
        ExecutiveActivityLog(title: 'Follow-up completed for Masjid Rahman', timestamp: '24 Sep 2026 - 04:15 PM'),
        ExecutiveActivityLog(title: 'Masjid information updated — Masjid Umar', timestamp: '24 Sep 2026 - 02:00 PM'),
        ExecutiveActivityLog(title: 'Visited Masjid Bilal', timestamp: '23 Sep 2026 - 05:30 PM'),
        ExecutiveActivityLog(title: 'New Masjid added — Masjid Al-Huda', timestamp: '23 Sep 2026 - 11:00 AM'),
      ],
      remarks: const [
        ExecutiveRemark(text: 'Collected committee details and verified prayer timings.', timestamp: '25 Sep 2026 - 10:30 AM', author: 'Abdul Rahman'),
        ExecutiveRemark(text: 'Discussed JAMAATH Digital Clock, Committee requested a product demonstration.', timestamp: '23 Sep 2026 - 05:30 PM', author: 'Admin'),
        ExecutiveRemark(text: 'Registration document is pending for verification.', timestamp: '23 Sep 2026 - 11:00 AM', author: 'Abdul Rahman'),
        ExecutiveRemark(text: 'Collected committee details and verified prayer timings.', timestamp: '22 Sep 2026 - 10:30 AM', author: 'Abdul Rahman'),
      ],
      masjidsAdded: 12,
      clockInstalled: 04,
      visitsMonth: 32,
      assignedMasjids: 18,
      pendingFollowups: 4,
      activeLeads: 11,
    ),
    ExecutiveDetail(
      id: 'E0028',
      name: 'Abdul Rahman',
      dob: '12 May 1992',
      gender: 'Male',
      mobile: '+91 98888 82222',
      whatsapp: '+91 98888 82222',
      email: 'abdul.r@jamaath.com',
      bloodGroup: 'A+',
      aadharNo: '1111 2222 3333',
      panNo: 'PAN123456',
      addressLine1: 'Anna Nagar',
      addressLine2: '',
      pincode: '600040',
      area: 'Anna Nagar',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      designation: 'Sales Executive',
      department: 'Sales & Operations',
      employmentType: 'Full Time',
      joiningDate: '10 Jan 2024',
      reportingManager: 'Mohammed Ibrahim',
      status: 'Active',
      distributorId: 'DST-0812',
      distributorName: 'ABC Digital Solutions',
      distributorAssignedDate: '10 Jan 2024',
      isIndependent: false,
      assignedAreas: const [],
      masjidsAdded: 18,
      clockInstalled: 04,
      visitsMonth: 28,
      assignedMasjids: 18,
      pendingFollowups: 2,
      activeLeads: 8,
    ),
  ];

  @override
  Future<List<ExecutiveDetail>> getExecutives() async {
    return List.from(_executives);
  }

  @override
  Future<ExecutiveDetail?> getExecutiveById(String id) async {
    try {
      return _executives.firstWhere((e) => e.id == id);
    } catch (_) {
      return _executives.isNotEmpty ? _executives.first : null;
    }
  }

  @override
  Future<void> saveExecutive(ExecutiveDetail executive) async {
    final idx = _executives.indexWhere((e) => e.id == executive.id);
    if (idx != -1) {
      _executives[idx] = executive;
    } else {
      _executives.insert(0, executive);
    }
  }

  @override
  Future<void> deleteExecutive(String id) async {
    _executives.removeWhere((e) => e.id == id);
  }
}
