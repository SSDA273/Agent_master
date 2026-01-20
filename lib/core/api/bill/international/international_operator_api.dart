
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class InternationalOperatorAPI {
  Future getInternationalOperator({
    required String country,
  }) async {
    const String subUrl = "/customer/bill-categories/countries";
    const String uri = AppAPI.baseUrl + subUrl;

    final response = await Api().dio.get(
      uri,
      queryParameters: {
        "isInternational": true,
        "country": country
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
