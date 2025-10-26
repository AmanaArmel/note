import 'package:flutter/foundation.dart';

class CalendarProvider extends ChangeNotifier {
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void select(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }
}


