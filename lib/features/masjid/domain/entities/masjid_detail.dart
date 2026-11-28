import 'package:equatable/equatable.dart';
import 'committee_member.dart';
import 'prayer_time.dart';

class MasjidDetail extends Equatable {
  final String id;
  final String name;
  final String clockStatus;
  final String area;
  final String city;
  final String state;
  final String country;
  final String contactNo;
  final String addedBy;
  final String role;
  final String updated;
  final String remarks;
  final String status;
  final String movements;
  final String madhab;
  final String establishedYear;
  final String capacity;
  final String registrationNumber;
  final String address;
  final double latitude;
  final double longitude;
  final List<CommitteeMember> committee;
  final List<PrayerTime> prayerTimes;

  const MasjidDetail({
    required this.id,
    required this.name,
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
    required this.movements,
    required this.madhab,
    required this.establishedYear,
    required this.capacity,
    required this.registrationNumber,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.committee,
    required this.prayerTimes,
  });

  @override
  List<Object?> get props => [
        id,
        name,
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
        movements,
        madhab,
        establishedYear,
        capacity,
        registrationNumber,
        address,
        latitude,
        longitude,
        committee,
        prayerTimes,
      ];
}
