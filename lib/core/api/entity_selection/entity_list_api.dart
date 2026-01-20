
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';
class EntityListAPI {
  Future getEntityList() async {
    const String subUrl = "/users/entities";
    const String uri = AppAPI.baseUrl + subUrl;
    final response = await Api().dio.post(
      uri,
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
