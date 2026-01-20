import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/core/api/bill/bill_service_fee_api.dart';
import 'package:unitey_agent/models/bill_service_fee_model/bill_service_fee_model.dart';

class BillServiceFeeNotifier extends ChangeNotifier {
  final BillServiceFeeAPI _billServiceFeeAPI=BillServiceFeeAPI();
  BillServiceFeeModel? _billServiceFeeModel;
  bool _isLoading = false;
  BillServiceFeeModel? get getBillServiceFee => _billServiceFeeModel;
 bool get getIsLoading => _isLoading;

  Future<String?> getBillFee({
    required BuildContext context,
    required String serviceId,
    required num amount,
    bool isInternational = false,
    String currency ="AED"
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      final listData = await _billServiceFeeAPI.getServiceBillFee(
          serviceId: serviceId,
          amount: amount,
        isInternational: isInternational,
        currency: currency
      );
      final statusCode = listData['statusCode'];
      final message = listData['message'];
      if(statusCode == 200){
        _billServiceFeeModel = BillServiceFeeModel.fromJson(listData);
        _isLoading = false;
        notifyListeners();
        return "ok";
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),
        backgroundColor: ColorManager.red,));
        _isLoading = false;
        notifyListeners();
        return null;
      }

    } catch(error){
      rethrow;
    }
  }
}
