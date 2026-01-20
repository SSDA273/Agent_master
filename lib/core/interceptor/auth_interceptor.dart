import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/main.dart';
import 'package:unitey_agent/screens/login/login_screen.dart';


class AuthInterceptor extends Interceptor {
  final Dio _dio;

  AuthInterceptor(this._dio);

  String? accessToken;
  final CacheService cacheService = CacheService();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final listOfPaths = <String>[
      // '${AppAPI.baseUrl}/auth/login/customer',
      // '${AppAPI.baseUrl}/auth/customer/sign_up',
      '${AppAPI.baseUrl}/auth/login',
    ];
    if (listOfPaths.contains(options.path.toString())) {
      return handler.next(options);
    }
    final listOfAgentAPI = <String>[
      '${AppAPI.baseUrl}/users/entities',
      '${AppAPI.baseUrl}/customer/under-entity',
      '${AppAPI.baseUrl}/customer/send-otp',
      '${AppAPI.baseUrl}/customer/verify-otp',
      '${AppAPI.baseUrl}/users/reset-password/otp',
      '${AppAPI.baseUrl}/users/reset-password/verify',
      '${AppAPI.baseUrl}/account-transactions/account-balance',
      '${AppAPI.baseUrl}/account-transactions/remittance-report',
      '${AppAPI.baseUrl}/account-transactions/utility-bill-report',
      '${AppAPI.baseUrl}/transactions/users-report',
      '${AppAPI.baseUrl}/account-transactions',
      '${AppAPI.baseUrl}/transactions/history',
    ];
    if(listOfAgentAPI.contains(options.path)){
      final aToken = await cacheService.readCache(key: "aToken");
      print("aToken is $aToken");
      options.headers.addAll({'Authorization': 'Bearer $aToken'});
      return handler.next(options);
    }else{
      final token = await cacheService.readCache(key: "cToken");
      print("cToken is $token");

      options.headers.addAll({'Authorization': 'Bearer $token'});
      // options.headers['Authorization'] = 'Bearer $token';

      return handler.next(options);
    }



  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if ((err.response?.statusCode == 401 &&
        err.response?.data["message"] == "Session Expired, Please Login Again")) {
      print("Token expired ");
      accessToken = null;
      cacheService.deleteCache(key: "aToken");
      const SnackBar snackBar = SnackBar(
          backgroundColor: Colors.red, content: Text("Session Expired"));
      snackbarKey.currentState?.showSnackBar(snackBar);
      navigatorKey.currentState!.pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false);
      // if (await refreshToken()) {
      //   print("Token expired checked");
      //   return handler.resolve(await _retry(err.requestOptions));
      // }
    }
    return handler.next(err);
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    return _dio.request<dynamic>(requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: options);
  }

  Future<bool> refreshToken() async {
    final refreshToken = await cacheService.readCache(key: 'refresh');
    final response =
    await _dio.post('/auth/refresh', data: {'refreshToken': refreshToken});
    print('refresh code${response.statusCode}');
    if (response.statusCode == 201) {
      accessToken = response.data;
      return true;
    } else {
      // refresh token is wrong
      print("refresh token expired");
      accessToken = null;
      cacheService.deleteCache(key: "aToken");
      return false;
    }
  }
}
