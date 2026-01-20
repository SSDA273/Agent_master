import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/entity_selection/customer_list_api.dart';
import 'package:unitey_agent/models/customer_list_model/customer_list_model.dart';

class CustomerListNotifier extends ChangeNotifier {
  final CustomersListAPI _customersListAPI = CustomersListAPI();
  CustomerListModel? _customerListModel;
  int _totalCustomerLength = 0;

  int get getTotalLength => _totalCustomerLength;
  CustomerListModel? get getCustomerList => _customerListModel;
  bool isLoading = false;

  Future<void> getCustomerLists({
    required BuildContext context,
    required String entityId,
    String? emiratesID
  }) async {
    try {
      isLoading = true;
      notifyListeners();
      final data = await _customersListAPI.getCustomersList(emiratesID: emiratesID,entityId: entityId);
      _customerListModel = CustomerListModel.fromJson(data);
      _totalCustomerLength = _customerListModel!.result!.length;
      isLoading = false;
      notifyListeners();
    }catch(error){
      rethrow;
    }
  }
}
