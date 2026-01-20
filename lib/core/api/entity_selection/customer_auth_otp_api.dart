import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/global_manager.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class CustomerAuthOTPAPI {
  Future sendOTP({
    required String customerId
  }) async {
    const String subUrl = "/customer/send-otp";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
        "entity_id": GlobalData.entityId,
        "entity_key": GlobalData.entityKey,
        "customer_id": customerId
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
