import 'package:equatable/equatable.dart';
import 'assigned_area.dart';
import 'executive_masjid_activity.dart';
import 'executive_activity_log.dart';
import 'executive_remark.dart';

class ExecutiveDetail extends Equatable {
  final String id;
  final String name;
  final String dob;
  final String gender;
  final String mobile;
  final String whatsapp;
  final String email;
  final String bloodGroup;
  final String aadharNo;
  final String panNo;
  final String addressLine1;
  final String addressLine2;
  final String pincode;
  final String area;
  final String city;
  final String state;
  final String country;
  final String designation;
  final String department;
  final String employmentType;
  final String joiningDate;
  final String reportingManager;
  final String status;
  final String distributorId;
  final String distributorName;
  final String distributorAssignedDate;
  final bool isIndependent;
  final List<AssignedArea> assignedAreas;
  final List<ExecutiveMasjidActivity> masjidActivities;
  final List<ExecutiveActivityLog> activityLogs;
  final List<ExecutiveRemark> remarks;
  final int masjidsAdded;
  final int clockInstalled;
  final int visitsMonth;
  final int assignedMasjids;
  final int pendingFollowups;
  final int activeLeads;

  const ExecutiveDetail({
    required this.id,
    required this.name,
    required this.dob,
    required this.gender,
    required this.mobile,
    required this.whatsapp,
    required this.email,
    required this.bloodGroup,
    required this.aadharNo,
    required this.panNo,
    required this.addressLine1,
    required this.addressLine2,
    required this.pincode,
    required this.area,
    required this.city,
    required this.state,
    required this.country,
    required this.designation,
    required this.department,
    required this.employmentType,
    required this.joiningDate,
    required this.reportingManager,
    required this.status,
    required this.distributorId,
    required this.distributorName,
    required this.distributorAssignedDate,
    required this.isIndependent,
    required this.assignedAreas,
    this.masjidActivities = const [],
    this.activityLogs = const [],
    this.remarks = const [],
    required this.masjidsAdded,
    required this.clockInstalled,
    required this.visitsMonth,
    required this.assignedMasjids,
    required this.pendingFollowups,
    required this.activeLeads,
  });

  ExecutiveDetail copyWith({
    String? id,
    String? name,
    String? dob,
    String? gender,
    String? mobile,
    String? whatsapp,
    String? email,
    String? bloodGroup,
    String? aadharNo,
    String? panNo,
    String? addressLine1,
    String? addressLine2,
    String? pincode,
    String? area,
    String? city,
    String? state,
    String? country,
    String? designation,
    String? department,
    String? employmentType,
    String? joiningDate,
    String? reportingManager,
    String? status,
    String? distributorId,
    String? distributorName,
    String? distributorAssignedDate,
    bool? isIndependent,
    List<AssignedArea>? assignedAreas,
    List<ExecutiveMasjidActivity>? masjidActivities,
    List<ExecutiveActivityLog>? activityLogs,
    List<ExecutiveRemark>? remarks,
    int? masjidsAdded,
    int? clockInstalled,
    int? visitsMonth,
    int? assignedMasjids,
    int? pendingFollowups,
    int? activeLeads,
  }) {
    return ExecutiveDetail(
      id: id ?? this.id,
      name: name ?? this.name,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      mobile: mobile ?? this.mobile,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      aadharNo: aadharNo ?? this.aadharNo,
      panNo: panNo ?? this.panNo,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      pincode: pincode ?? this.pincode,
      area: area ?? this.area,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      designation: designation ?? this.designation,
      department: department ?? this.department,
      employmentType: employmentType ?? this.employmentType,
      joiningDate: joiningDate ?? this.joiningDate,
      reportingManager: reportingManager ?? this.reportingManager,
      status: status ?? this.status,
      distributorId: distributorId ?? this.distributorId,
      distributorName: distributorName ?? this.distributorName,
      distributorAssignedDate: distributorAssignedDate ?? this.distributorAssignedDate,
      isIndependent: isIndependent ?? this.isIndependent,
      assignedAreas: assignedAreas ?? this.assignedAreas,
      masjidActivities: masjidActivities ?? this.masjidActivities,
      activityLogs: activityLogs ?? this.activityLogs,
      remarks: remarks ?? this.remarks,
      masjidsAdded: masjidsAdded ?? this.masjidsAdded,
      clockInstalled: clockInstalled ?? this.clockInstalled,
      visitsMonth: visitsMonth ?? this.visitsMonth,
      assignedMasjids: assignedMasjids ?? this.assignedMasjids,
      pendingFollowups: pendingFollowups ?? this.pendingFollowups,
      activeLeads: activeLeads ?? this.activeLeads,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        dob,
        gender,
        mobile,
        whatsapp,
        email,
        bloodGroup,
        aadharNo,
        panNo,
        addressLine1,
        addressLine2,
        pincode,
        area,
        city,
        state,
        country,
        designation,
        department,
        employmentType,
        joiningDate,
        reportingManager,
        status,
        distributorId,
        distributorName,
        distributorAssignedDate,
        isIndependent,
        assignedAreas,
        masjidActivities,
        activityLogs,
        remarks,
        masjidsAdded,
        clockInstalled,
        visitsMonth,
        assignedMasjids,
        pendingFollowups,
        activeLeads,
      ];
}
