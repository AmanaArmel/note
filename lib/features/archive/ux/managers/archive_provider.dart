import 'package:flutter/foundation.dart';

class ArchiveProvider extends ChangeNotifier {
  int _archivedCount = 0;

  int get archivedCount => _archivedCount;

  void archiveOne() {
    _archivedCount++;
    notifyListeners();
  }
  
}


