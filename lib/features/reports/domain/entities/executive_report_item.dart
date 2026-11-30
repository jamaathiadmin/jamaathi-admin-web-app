import 'package:equatable/equatable.dart';

class ExecutiveReportItem extends Equatable {
  final String executiveId;
  final String executiveName;
  final String assignedArea;
  final String city;
  final String state;
  final String country;
  final int masjidsAdded;
  final int clockInstalled;
  final String contactNo;
  final String status; // 'Active', 'Inactive'

  const ExecutiveReportItem({
    required this.executiveId,
    required this.executiveName,
    required this.assignedArea,
    required this.city,
    required this.state,
    required this.country,
    required this.masjidsAdded,
    required this.clockInstalled,
    required this.contactNo,
    required this.status,
  });

  @override
  List<Object?> get props => [
        executiveId,
        executiveName,
        assignedArea,
        city,
        state,
        country,
        masjidsAdded,
        clockInstalled,
        contactNo,
        status,
      ];
}
