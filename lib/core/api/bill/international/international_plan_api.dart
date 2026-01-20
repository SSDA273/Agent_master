
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class InternationalPlanAPI {
  Future getInternationalPlan({required String productId,serviceId,circleId}) async {
    const String subUrl = "/integration/plan-api";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
      "products_id": productId,
      "service_id": serviceId,
      "code": circleId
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
