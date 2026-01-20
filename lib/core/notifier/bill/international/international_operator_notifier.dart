import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/bill/international/international_operator_api.dart';
import 'package:unitey_agent/models/bill_list_model/bill_list_model.dart';

class InternationalOperatorNotifier extends ChangeNotifier {
  final InternationalOperatorAPI _operatorAPI=InternationalOperatorAPI();

  BillListModel? _operatorList;
  bool isLoading = false;

  BillListModel? get getOperatorList => _operatorList;

  Future<void> getOperator({
    required BuildContext context,
    required String country
  }) async {
    try {
      isLoading = true;
        final listData = await _operatorAPI.getInternationalOperator(country: country);
      _operatorList = BillListModel.fromJson(listData);
      isLoading = false;
      notifyListeners();
    } catch(error){
      rethrow;
    }
  }
}
