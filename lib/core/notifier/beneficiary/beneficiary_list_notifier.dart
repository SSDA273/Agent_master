import 'dart:io';
import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/beneficiary/beneficiary_list_api.dart';
import 'package:unitey_agent/models/beneficiary_model/beneficiary_model.dart';

class BeneficiaryListNotifier extends ChangeNotifier {
  final BeneficiaryListAPI _beneficiaryListAPI = BeneficiaryListAPI();
  BeneficiaryModel? _beneficiary;
  bool isLoading = false;
  int _totalShiftLength = 0;

  int get getTotalLength => _totalShiftLength;

  BeneficiaryModel? get getBeneficiaryModel => _beneficiary;

  Future<void> getBeneficiaryList({
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      final listData = await _beneficiaryListAPI.getBeneficiaryList();
      _beneficiary = BeneficiaryModel.fromJson(listData);
      _totalShiftLength = _beneficiary!.result!.length;
      print("length $_totalShiftLength");
      isLoading = false;
      notifyListeners();
    } catch(error){
      rethrow;
    }
  }
}
