import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/global_manager.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

class ForgotPasswordAPI {
  Future setNewPassword(
      {required String userName,
      required String mobileNumber,
      required String newPassword}) async {
    const String subUrl = "/auth/user/forgot-password/otp/change_password";
    const String uri = AppAPI.baseUrl + subUrl;
    final bodyData = json.encode({
      "username": userName,
      "mobileNumber": mobileNumber,
      "entity_id": GlobalData.entityId,
      "entity_key": GlobalData.entityKey,
      "new_password": newPassword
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
