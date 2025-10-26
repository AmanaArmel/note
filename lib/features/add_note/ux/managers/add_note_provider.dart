import 'package:flutter/foundation.dart';

class AddNoteProvider extends ChangeNotifier {
  String _title = '';
  String _details = '';

  String get title => _title;
  String get details => _details;

  void setTitle(String value) {
    _title = value;
    notifyListeners();
  }

  void setDetails(String value) {
    _details = value;
    notifyListeners();
  }

  void reset() {
    _title = '';
    _details = '';
    notifyListeners();
  }
}


