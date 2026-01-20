import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/global_manager.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class ResetPinAPI {
  Future setNewPain(
      {required String currentPin,
        required String newPin}) async {
    const String subUrl = "/users/reset-password/otp";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
        "current_password": currentPin,
        "new_password": newPin,
      "entity_id": GlobalData.entityId,
      "entity_key": GlobalData.entityKey,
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
