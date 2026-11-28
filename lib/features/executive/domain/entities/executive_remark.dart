import 'package:equatable/equatable.dart';

class ExecutiveRemark extends Equatable {
  final String text;
  final String timestamp;
  final String author;

  const ExecutiveRemark({
    required this.text,
    required this.timestamp,
    required this.author,
  });

  @override
  List<Object?> get props => [text, timestamp, author];
}
