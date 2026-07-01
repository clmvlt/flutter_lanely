import 'package:flutter/widgets.dart';

class AppLanguage extends ChangeNotifier {
  AppLanguage([String code = 'en']) : _code = _normalize(code);

  String _code;

  String get code => _code;

  Locale get locale => Locale(_code);

  set code(String value) {
    final normalized = _normalize(value);
    if (normalized == _code) return;
    _code = normalized;
    notifyListeners();
  }

  static String _normalize(String value) => value == 'fr' ? 'fr' : 'en';
}
