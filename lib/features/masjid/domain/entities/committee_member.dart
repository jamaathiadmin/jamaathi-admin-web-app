import 'package:equatable/equatable.dart';

class CommitteeMember extends Equatable {
  final int sNo;
  final String name;
  final String role;
  final String mobileNo;

  const CommitteeMember({
    required this.sNo,
    required this.name,
    required this.role,
    required this.mobileNo,
  });

  @override
  List<Object?> get props => [sNo, name, role, mobileNo];
}
