import 'package:intl/intl.dart';

class FormatDateTime{
  static String formatDate(String inputDate) {
    DateTime dateTime = DateTime.parse(inputDate);
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

}
