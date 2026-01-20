import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';
import 'package:unitey_agent/constant/global_manager.dart';

class FeeCalculationAPI {
  Future getTotalRemittanceFee({
    required String feeFxId,
    required num amount,
    required String commissionType //customer or agent
  }) async {
    const String subUrl = "/remittance/fees-calculation";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
      "entity_id": GlobalData.entityId,
      "entity_key": GlobalData.entityKey,
      "debit_amount": amount,
      "fee_fx_id":feeFxId,
      "type": commissionType
    });
    final response = await Api().dio.post(
      uri,
      data: bodyData,
      options: Options(
        // headers: {"accept": "*/*'", "content-type": "application/json"},
        contentType: 'application/json',
      ),
    );

    final statusCode = response.statusCode;

    final body = response.data;
    if (statusCode == 201 || statusCode == 200) {
      return body;
    }
  }
}
