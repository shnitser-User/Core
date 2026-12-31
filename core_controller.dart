import 'package:flutter/foundation.dart';
import '../models/snt_token_model.dart';
import '../services/core_service.dart';

/// Контролер CORE, що з'єднує CoreService з шаром відображення (views).
class CoreController extends ChangeNotifier {
  final CoreService _service;

  CoreController({CoreService? service}) : _service = service ?? CoreService();

  SntTokenModel get tokenState => _service.state;

  void addReward(double amount) {
    _service.credit(amount);
    notifyListeners();
  }
}
