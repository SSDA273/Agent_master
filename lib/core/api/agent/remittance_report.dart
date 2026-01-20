import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class RemittanceReportAPI {
  Future getRemittanceDetails({required DateTime fromDate,required DateTime toDate}) async {
    const String subUrl = "/account-transactions/remittance-report";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
      "fromDate": fromDate.toString(),
      "toDate": toDate.toString()
    });
    final response = await Api().dio.post(
      uri,
      data: bodyData,
      options: Options(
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
