import 'package:equatable/equatable.dart';

class ExecutiveActivityLog extends Equatable {
  final String title;
  final String timestamp;

  const ExecutiveActivityLog({
    required this.title,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [title, timestamp];
}
