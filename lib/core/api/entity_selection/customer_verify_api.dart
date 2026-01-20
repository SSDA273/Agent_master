import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class CustomerVerifyAPI {
  Future verifyCustomer(
      {required String customerId, required String otpNumber}) async {
    const String subUrl = "/customer/verify-otp";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({"otp": otpNumber, "customer_id": customerId});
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
