import 'package:flutter/material.dart';

class CheckoutViewModel extends ChangeNotifier {
  int _selectedPaymentIndex = 0;

  int get selectedPaymentIndex => _selectedPaymentIndex;

  void selectPayment(int index) {
    _selectedPaymentIndex = index;
    notifyListeners();
  }
}
