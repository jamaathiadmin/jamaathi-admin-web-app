import '../../domain/entities/masjid_detail.dart';
import '../../domain/entities/committee_member.dart';
import '../../domain/entities/prayer_time.dart';
import '../../domain/repositories/masjid_repository.dart';

class MasjidRepositoryImpl implements MasjidRepository {
  final List<MasjidDetail> _masjids = [
    MasjidDetail(
      id: 'MD0421',
      name: 'Masjid Noor',
      clockStatus: 'Online',
      area: 'Anna Nagar',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 98888 88222',
      addedBy: 'Abdul',
      role: 'Executive',
      updated: '2 hrs ago',
      remarks: 'Registration document is pending for verification.',
      status: 'Active',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Hanafi',
      establishedYear: '1898',
      capacity: '750 people',
      registrationNumber: 'TN-MAS-1898-00421',
      address: '24, 2nd Street, Anna Nagar East, Chennai - 600102',
      latitude: 13.0878,
      longitude: 80.2170,
      committee: const [
        CommitteeMember(sNo: 1, name: 'Muhammad Ibrahim', role: 'Secretary', mobileNo: '+91 98888 88888'),
        CommitteeMember(sNo: 2, name: 'Abdul Rahman', role: 'Joint Secretary', mobileNo: '+91 98888 88888'),
        CommitteeMember(sNo: 3, name: 'Ahamed Kasim', role: 'Committee Member', mobileNo: '+91 98888 88888'),
        CommitteeMember(sNo: 4, name: 'Faisal Ahmed', role: 'Committee Member', mobileNo: '+91 98888 88888'),
        CommitteeMember(sNo: 5, name: 'Ibrahim Khan', role: 'Committee Member', mobileNo: '+91 98888 88888'),
      ],
      prayerTimes: const [
        PrayerTime(waqt: 'FAJR', startEnd: '05:20 - 06:20'),
        PrayerTime(waqt: 'ZUHR', startEnd: '12:45 - 15:30'),
        PrayerTime(waqt: 'ASR (HANAFI)', startEnd: '15:30 - 18:00'),
        PrayerTime(waqt: 'MAGHRIB', startEnd: '18:18 - 19:20'),
        PrayerTime(waqt: 'ISHA (HANAFI)', startEnd: '19:30 - 04:55'),
        PrayerTime(waqt: 'JUMMA', startEnd: '12:45 - 15:30'),
      ],
    ),
    MasjidDetail(
      id: 'MS00124',
      name: 'Masjid E Mamoor',
      clockStatus: 'Not Installed',
      area: 'Anna Nagar',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 98888 88222',
      addedBy: 'Abdul',
      role: 'Executive',
      updated: '2 hrs ago',
      remarks: 'Registration document is pending for verification.',
      status: 'Active',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Hanafi',
      establishedYear: '1910',
      capacity: '1200 people',
      registrationNumber: 'TN-MAS-1910-00124',
      address: '10, Main Road, Anna Nagar, Chennai - 600040',
      latitude: 13.0850,
      longitude: 80.2100,
      committee: const [
        CommitteeMember(sNo: 1, name: 'Suleiman Ali', role: 'Secretary', mobileNo: '+91 98888 77777'),
      ],
      prayerTimes: const [
        PrayerTime(waqt: 'FAJR', startEnd: '05:20 - 06:20'),
        PrayerTime(waqt: 'ZUHR', startEnd: '12:45 - 15:30'),
        PrayerTime(waqt: 'ASR', startEnd: '15:30 - 18:00'),
        PrayerTime(waqt: 'MAGHRIB', startEnd: '18:18 - 19:20'),
        PrayerTime(waqt: 'ISHA', startEnd: '19:30 - 04:55'),
      ],
    ),
    MasjidDetail(
      id: 'MS00125',
      name: 'Jamia Masjid',
      clockStatus: 'Online',
      area: 'Royapettah',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 98888 88333',
      addedBy: 'Rahman',
      role: 'Employee',
      updated: '3 hrs ago',
      remarks: 'Verification process initiated.',
      status: 'Inactive',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Shafi',
      establishedYear: '1950',
      capacity: '800 people',
      registrationNumber: 'TN-MAS-1950-00125',
      address: '45, Royapettah High Road, Chennai - 600014',
      latitude: 13.0530,
      longitude: 80.2620,
      committee: const [],
      prayerTimes: const [],
    ),
    MasjidDetail(
      id: 'MS00126',
      name: 'Masjid Al Huda',
      clockStatus: 'Online',
      area: 'T Nagar',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 98543 21890',
      addedBy: 'Rashid',
      role: 'Employee',
      updated: '30 mins ago',
      remarks: 'Awaiting final approval.',
      status: 'Inactive',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Hanafi',
      establishedYear: '1985',
      capacity: '500 people',
      registrationNumber: 'TN-MAS-1985-00126',
      address: '12, Usman Road, T Nagar, Chennai - 600017',
      latitude: 13.0418,
      longitude: 80.2341,
      committee: const [],
      prayerTimes: const [],
    ),
    MasjidDetail(
      id: 'MS00127',
      name: 'Masjid Al Falah',
      clockStatus: 'Online',
      area: 'Virugambakkam',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 91234 56789',
      addedBy: 'Rashid',
      role: 'Employee',
      updated: '15 mins ago',
      remarks: 'Documents submitted for verification.',
      status: 'Active',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Hanafi',
      establishedYear: '2001',
      capacity: '600 people',
      registrationNumber: 'TN-MAS-2001-00127',
      address: '5, Arcot Road, Virugambakkam, Chennai - 600092',
      latitude: 13.0522,
      longitude: 80.1912,
      committee: const [],
      prayerTimes: const [],
    ),
    MasjidDetail(
      id: 'MS00128',
      name: 'Masjid E Rahman',
      clockStatus: 'Offline',
      area: 'Adyar',
      city: 'Chennai',
      state: 'Tamilnadu',
      country: 'India',
      contactNo: '+91 99999 77665',
      addedBy: 'Zainab',
      role: 'Employee',
      updated: '5 mins ago',
      remarks: 'Pending verification from authorities.',
      status: 'Active',
      movements: "Ahlus sunnah wal Jama'ah",
      madhab: 'Shafi',
      establishedYear: '1978',
      capacity: '950 people',
      registrationNumber: 'TN-MAS-1978-00128',
      address: '8, LB Road, Adyar, Chennai - 600020',
      latitude: 13.0012,
      longitude: 80.2565,
      committee: const [],
      prayerTimes: const [],
    ),
  ];

  @override
  Future<List<MasjidDetail>> getMasjids() async {
    return List.from(_masjids);
  }

  @override
  Future<MasjidDetail?> getMasjidById(String id) async {
    try {
      return _masjids.firstWhere((m) => m.id == id);
    } catch (_) {
      return _masjids.isNotEmpty ? _masjids.first : null;
    }
  }

  @override
  Future<void> addCommitteeMember(String masjidId, String name, String role, String mobile) async {
    final idx = _masjids.indexWhere((m) => m.id == masjidId);
    if (idx != -1) {
      final current = _masjids[idx];
      final newSNo = current.committee.length + 1;
      final updatedCommittee = List<CommitteeMember>.from(current.committee)
        ..add(CommitteeMember(sNo: newSNo, name: name, role: role, mobileNo: mobile));

      _masjids[idx] = MasjidDetail(
        id: current.id,
        name: current.name,
        clockStatus: current.clockStatus,
        area: current.area,
        city: current.city,
        state: current.state,
        country: current.country,
        contactNo: current.contactNo,
        addedBy: current.addedBy,
        role: current.role,
        updated: current.updated,
        remarks: current.remarks,
        status: current.status,
        movements: current.movements,
        madhab: current.madhab,
        establishedYear: current.establishedYear,
        capacity: current.capacity,
        registrationNumber: current.registrationNumber,
        address: current.address,
        latitude: current.latitude,
        longitude: current.longitude,
        committee: updatedCommittee,
        prayerTimes: current.prayerTimes,
      );
    }
  }

  @override
  Future<void> deleteCommitteeMember(String masjidId, int sNo) async {
    final idx = _masjids.indexWhere((m) => m.id == masjidId);
    if (idx != -1) {
      final current = _masjids[idx];
      final updatedCommittee = current.committee.where((c) => c.sNo != sNo).toList();

      _masjids[idx] = MasjidDetail(
        id: current.id,
        name: current.name,
        clockStatus: current.clockStatus,
        area: current.area,
        city: current.city,
        state: current.state,
        country: current.country,
        contactNo: current.contactNo,
        addedBy: current.addedBy,
        role: current.role,
        updated: current.updated,
        remarks: current.remarks,
        status: current.status,
        movements: current.movements,
        madhab: current.madhab,
        establishedYear: current.establishedYear,
        capacity: current.capacity,
        registrationNumber: current.registrationNumber,
        address: current.address,
        latitude: current.latitude,
        longitude: current.longitude,
        committee: updatedCommittee,
        prayerTimes: current.prayerTimes,
      );
    }
  }
}
