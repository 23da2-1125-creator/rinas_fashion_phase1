import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  bool _acceptedTerms = false;

  bool get acceptedTerms => _acceptedTerms;

  void setAcceptedTerms(bool value) {
    _acceptedTerms = value;
    notifyListeners();
  }
}
