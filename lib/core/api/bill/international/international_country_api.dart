
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class InternationalCountryAPI {
  Future getInternationalCountry({
    required String subCategoryId,
  }) async {
    const String subUrl = "/customer/get-countries";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
      "service_sub_category_id": subCategoryId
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
