import 'package:equatable/equatable.dart';

class ExecutiveMasjidActivity extends Equatable {
  final String masjidId;
  final String masjidName;
  final String location;
  final String contactNo;
  final String clockStatus; // Interested, Installed, Not-Interested, Offline, Online
  final String assignedDate;
  final String lastVisitDate;
  final String status; // Pending, Follow-up, Completed, Overdue

  const ExecutiveMasjidActivity({
    required this.masjidId,
    required this.masjidName,
    required this.location,
    required this.contactNo,
    required this.clockStatus,
    required this.assignedDate,
    required this.lastVisitDate,
    required this.status,
  });

  @override
  List<Object?> get props => [
        masjidId,
        masjidName,
        location,
        contactNo,
        clockStatus,
        assignedDate,
        lastVisitDate,
        status,
      ];
}
