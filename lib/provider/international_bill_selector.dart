import 'package:flutter/material.dart';

import '../models/bill_list_model/bill_product_model.dart';
import '../models/circle_model/circle_result_model.dart';
import '../models/international_plan_model/plan_result_model.dart';

class InternationalBillSelector extends ChangeNotifier {
  late BillProductModel _selectedOperator;
  late CircleResultModel _selectedCircle;
  late PlanResultModel _selectedPlan;
  late String _mobileNumber;
  late String _currency;
  late String _prefixCode;
  late String _amount;

  BillProductModel get getSelectedOperator => _selectedOperator;
  CircleResultModel get getSelectedCircle => _selectedCircle;
  PlanResultModel get getSelectedPlan => _selectedPlan;
  String get getMobileNumber => _mobileNumber;
  String get getCurrency => _currency;
  String get getPrefixCode => _prefixCode;
  String get getAmount => _amount;

  void selectOperator(BillProductModel operator) {
    _selectedOperator = operator;
    notifyListeners();
  }

  void selectCircle(CircleResultModel circle) {
    _selectedCircle = circle;
    notifyListeners();
  }
  void selectPlan(PlanResultModel plan) {
    _selectedPlan = plan;
    notifyListeners();
  }

  void selectCurrency({required String currency,required String prefixCode}){
    _currency = currency;
    _prefixCode = prefixCode;
    notifyListeners();
}

  void enteredRechargeData({required String number,required String amount}){
    _mobileNumber = number;
    _amount = amount;
    notifyListeners();
  }

}
