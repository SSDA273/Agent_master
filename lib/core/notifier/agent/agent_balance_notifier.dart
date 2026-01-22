import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/agent/agent_balance_api.dart';

class AgentBalanceNotifier extends ChangeNotifier {
  final AgentBalanceAPI _agentBalanceAPI = AgentBalanceAPI();

  String? _accountBalance;
  bool isLoading = false;
  // int _totalShiftLength = 0;
  // int get getTotalLength => _totalShiftLength;

  String? get getAccountBalance => _accountBalance;

  Future<void> getBalanceDetails({
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final detailsData = await _agentBalanceAPI.getBalanceDetails();
      final statusCode = detailsData['statusCode'];
      if(statusCode == 200){
        isLoading = false;
        final result = detailsData['result'];
        _accountBalance = result != null ? result['balance']?.toString() ?? '0' : '0';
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
