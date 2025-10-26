import 'package:flutter/foundation.dart';

class ProfileProvider extends ChangeNotifier {
  String _username = 'Guest';

  String get username => _username;

  void setUsername(String value) {
    _username = value;
    notifyListeners();
  }
}


