import 'dart:io';
import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/bill/bill_list_api.dart';
import 'package:unitey_agent/models/bill_list_model/bill_list_model.dart';

class BillListNotifier extends ChangeNotifier {
  final BillListAPI _billListAPI=BillListAPI();
  BillListModel? _domesticBillList;
  BillListModel? _internationalBillList;
  bool isLoading = false;
  int _totalDomesticLength = 0;
  int _totalInternationalLength = 0;

  int get getTotalDomesticLength => _totalDomesticLength;
  int get getInternationalLength => _totalInternationalLength;

  BillListModel? get getDomesticBillModel => _domesticBillList;
  BillListModel? get getInternationalBillModel => _internationalBillList;

  Future<void> getBillList({
    required BuildContext context,
    required bool isInternational
  }) async {
    try {
      isLoading = true;
      if(isInternational){
        final listData = await _billListAPI.getBillList(isInternational:isInternational);
        _internationalBillList = BillListModel.fromJson(listData);
        _totalInternationalLength = _internationalBillList!.result!.length;
      }else{
        final listData = await _billListAPI.getBillList(isInternational:isInternational);
        _domesticBillList = BillListModel.fromJson(listData);
        _totalDomesticLength = _domesticBillList!.result!.length;
      }

      isLoading = false;
      notifyListeners();
    } catch(error){
      rethrow;
    }
  }
}
