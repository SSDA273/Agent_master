import 'dart:io';
import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/remittance/exchange_house_list_api.dart';
import 'package:unitey_agent/models/exchange_house_model/exchange_house_model.dart';
import 'package:unitey_agent/models/exchange_house_model/exchange_product_model.dart';

class ExchangeHouseListNotifier extends ChangeNotifier {
  final ExchangeHouseListAPI _exchangeHouseListAPI =ExchangeHouseListAPI();
  ExchangeHouseModel? _exchangeHouseModel;
  bool isLoading = true;
  int _totalExchangeHouseLength = 0;
  bool _isResultAvailable=true;
  String? exchangeHouseName;
  String? serviceId;
  num? flatFee;

  num? selectedExchangeRate;
  String selectedExchangeHouse="y";

  num fee = 0;

  int get getTotalLength => _totalExchangeHouseLength;
  bool get getIsResultIsEmpty => _isResultAvailable;
  ExchangeProductModel? _productModel;
  ExchangeHouseModel? get getExchangeHouseModel => _exchangeHouseModel;
  ExchangeProductModel? get getProductModel => _productModel;

  void selectExchangeHouse(ExchangeProductModel productModel){
    _productModel = productModel;
    exchangeHouseName = productModel.name.toString();
flatFee =productModel.fee!.feeFlat;
    serviceId = productModel.serviceId;
    selectedExchangeHouse = productModel.id.toString();
    selectedExchangeRate = productModel.fee!.fxRate!;
    notifyListeners();
  }
  void deSelectExchangeHouse(ExchangeProductModel productModel){
    exchangeHouseName = "";
    fee = 0;
    serviceId = null;
    selectedExchangeHouse = "deSelected";
    selectedExchangeRate = 0;
    notifyListeners();
  }


  Future<void> getExchangeHouseList({
    required BuildContext context,
    required String fromCurrency,
    required String toCurrency,
  }) async {
    try {
      isLoading = true;
      final listData = await _exchangeHouseListAPI.getExchangeHouseList(fromCurrency: fromCurrency, toCurrency: toCurrency);
      _exchangeHouseModel = ExchangeHouseModel.fromJson(listData);
      _isResultAvailable =_exchangeHouseModel!.result!.isEmpty;

      notifyListeners();
      print("isResultAvailable $_isResultAvailable");
      if(_isResultAvailable ==false){
        _totalExchangeHouseLength = _exchangeHouseModel!.result![0].products!.length;
        selectExchangeHouse(_exchangeHouseModel!.result![0].products!.first);
        _productModel = _exchangeHouseModel!.result![0].products!.first;
        print("Total Exchange Length $_totalExchangeHouseLength");
      }else{
        _totalExchangeHouseLength =0;
      }
      print("total length $_totalExchangeHouseLength");
      isLoading = false;
      notifyListeners();
    } catch (error) {
      rethrow;
    }
  }
}
