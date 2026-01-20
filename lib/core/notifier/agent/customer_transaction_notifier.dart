import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/agent/customer_transaction_api.dart';
import '../../../models/customer_transaction_model/customer_transaction_model.dart';

class CustomerTransactionsNotifier extends ChangeNotifier {
  final CustomerTransactionAPI _customerTransactionAPI = CustomerTransactionAPI();

  bool isLoading = true;
  CustomerTransactionModel? _customerTransactionModel;
  int _totalShiftLength = 0;
  int get getTotalLength => _totalShiftLength;

  CustomerTransactionModel? get getCustomerModel => _customerTransactionModel;

  Future<void> getCustomerTransactions({
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final detailsData = await _customerTransactionAPI.getCustomerTransactions();
      final statusCode = detailsData['statusCode'];
      if(statusCode == 200){
        isLoading = false;
        _customerTransactionModel = CustomerTransactionModel.fromJson(detailsData);
        _totalShiftLength = _customerTransactionModel!.result!.length;
        notifyListeners();
      }
      isLoading = false;
      notifyListeners();
    }catch(error){
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
}
