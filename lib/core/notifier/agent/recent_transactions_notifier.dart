import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/agent/recent_transactions_api.dart';
import 'package:unitey_agent/models/recent_transactions_model/recent_transaction_model.dart';

class AgentRecentTransactionsNotifier extends ChangeNotifier {
  final AgentRecentTransactionAPI _recentTransactionAPI = AgentRecentTransactionAPI();

  bool isLoading = true;
  RecentTransactionModel? _recentTransactionModel;
  int _totalShiftLength = 0;
  int get getTotalLength => _totalShiftLength;

  RecentTransactionModel? get getRecentModel => _recentTransactionModel;

  Future<void> getRecentTransactions({
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final detailsData = await _recentTransactionAPI.getAgentRecentTransactions();
      final statusCode = detailsData['statusCode'];
      if(statusCode == 200){
        isLoading = false;
        _recentTransactionModel = RecentTransactionModel.fromJson(detailsData);
        _totalShiftLength = _recentTransactionModel!.result!.length;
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
