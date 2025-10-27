import 'package:flutter/foundation.dart';
import '../models/wreck.dart';

class WreckService extends ChangeNotifier {
  final List<Wreck> _wrecks = [
    Wreck(
      id: '1',
      name: 'SS Thistlegorm',
      description: 'British armed Merchant Navy ship sunk in 1941.',
      location: 'Red Sea, Egypt',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/3b/Thistlegorm.jpg',
      discoveredDate: DateTime(1956, 3, 15),
    ),
  ];

  List<Wreck> get wrecks => List.unmodifiable(_wrecks);

  void addWreck(Wreck wreck) {
    _wrecks.add(wreck);
    notifyListeners();
  }

  void updateWreck(String id, Wreck newWreck) {
    final index = _wrecks.indexWhere((w) => w.id == id);
    if (index != -1) {
      _wrecks[index] = newWreck;
      notifyListeners();
    }
  }

  void deleteWreck(String id) {
    _wrecks.removeWhere((w) => w.id == id);
    notifyListeners();
  }
}
