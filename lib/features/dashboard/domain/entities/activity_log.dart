import 'package:equatable/equatable.dart';

class ActivityLog extends Equatable {
  final String title;
  final String description;
  final String timeAgo;
  final bool isError;

  const ActivityLog({
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.isError,
  });

  @override
  List<Object?> get props => [title, description, timeAgo, isError];
}
