import 'package:equatable/equatable.dart';

class MasjidReportItem extends Equatable {
  final String masjidId;
  final String masjidName;
  final String clockStatus; // 'Online', 'Offline', 'Not Installed'
  final String area;
  final String city;
  final String state;
  final String country;
  final String contactNo;
  final String addedBy;
  final String role; // 'Executive', 'Employee'
  final String updated; // e.g. '2 hrs ago'
  final String remarks;
  final String status; // 'Active', 'Inactive'

  const MasjidReportItem({
    required this.masjidId,
    required this.masjidName,
    required this.clockStatus,
    required this.area,
    required this.city,
    required this.state,
    required this.country,
    required this.contactNo,
    required this.addedBy,
    required this.role,
    required this.updated,
    required this.remarks,
    required this.status,
  });

  @override
  List<Object?> get props => [
        masjidId,
        masjidName,
        clockStatus,
        area,
        city,
        state,
        country,
        contactNo,
        addedBy,
        role,
        updated,
        remarks,
        status,
      ];
}
