import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/bill/international/international_country_api.dart';

class InternationalCountryNotifier extends ChangeNotifier {
  final InternationalCountryAPI _countryAPI = InternationalCountryAPI();

  List _countryList = [];
  bool isLoading = false;

  List get getCountryList => _countryList;

  Future<void> getCountry({
    required BuildContext context,
    required String subCategoryId
  }) async {
    try {
      isLoading = true;
      final listData = await _countryAPI.getInternationalCountry(subCategoryId: subCategoryId);
      final statusCode = listData["statusCode"];
      if(statusCode == 200){
         _countryList = listData['result'][0]['country'];

        isLoading = false;
        notifyListeners();
      }
      isLoading = false;
      notifyListeners();
    } catch(error){
      rethrow;
    }
  }
}
