import 'package:flutter/material.dart';

class AddEventProvider extends ChangeNotifier {
  String _title = '';
  DateTime? _selectedDate;

  String get title => _title;
  DateTime? get selectedDate => _selectedDate;

  void setTitle(String title) {
    _title = title;
    notifyListeners();
  }

  void selectDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  void reset() {
    _title = '';
    _selectedDate = null;
    notifyListeners();
  }
}
