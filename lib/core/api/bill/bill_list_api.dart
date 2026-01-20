
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class BillListAPI {
  Future getBillList({required bool isInternational}) async {
    const String subUrl = "/customer/bill-categories";
    const String uri = AppAPI.baseUrl + subUrl;
    final response = await Api().dio.get(
      uri,
      queryParameters: {
        "isInternational": isInternational
      },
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
