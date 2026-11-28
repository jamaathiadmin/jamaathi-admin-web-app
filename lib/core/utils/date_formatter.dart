import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String formatHeaderDate([DateTime? dateTime]) {
    final dt = dateTime ?? DateTime.now();
    return DateFormat('EEEE, d MMMM yyyy').format(dt);
  }
}
