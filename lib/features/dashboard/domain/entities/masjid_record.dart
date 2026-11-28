import 'package:equatable/equatable.dart';

class MasjidRecord extends Equatable {
  final String id;
  final String name;
  final String location;
  final String contact;
  final String clockStatus;
  final String addedBy;
  final String status;

  const MasjidRecord({
    required this.id,
    required this.name,
    required this.location,
    required this.contact,
    required this.clockStatus,
    required this.addedBy,
    required this.status,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        location,
        contact,
        clockStatus,
        addedBy,
        status,
      ];
}
