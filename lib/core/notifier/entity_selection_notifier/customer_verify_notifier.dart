import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/entity_selection/customer_verify_api.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/screens/main_screen.dart';
import 'package:unitey_agent/widgets/error_alert.dart';

class CustomerVerifyNotifier extends ChangeNotifier {
  final CustomerVerifyAPI _customerVerifyAPI =CustomerVerifyAPI();
  final CacheService _cacheService = CacheService();

  Map<String, dynamic> parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('invalid token');
    }

    final payload = getJsonFromJWT(parts[1]);
    final payloadMap = json.decode(payload);
    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('invalid payload');
    }
    return payloadMap;
  }

  String getJsonFromJWT(String splittedToken) {
    String normalizedSource = base64Url.normalize(splittedToken);
    return utf8.decode(base64Url.decode(normalizedSource));
  }

  Future<void> customerLogin({
    required BuildContext context,
    required String customerId,
    required String otpNumber,
  }) async {
    try {
      final userData = await _customerVerifyAPI.verifyCustomer(customerId: customerId, otpNumber: otpNumber);
      // final message = userData['message'];
      final statusCode = userData['statusCode'];
      if (statusCode == 200) {
        final userToken = userData['result']['token_data']['access_token'];
        final refreshToken = userData['result']['token_data']['refresh_token'];
        await _cacheService.writeCache(key: "cToken", value: userToken);
        await _cacheService.writeCache(key: "cRefresh", value: refreshToken);
        // final token = await cacheService.readCache(key: "token");
        final payloadMap = parseJwt(userToken);
        print("customer id is ${payloadMap['sub']}");
        final _customerId = payloadMap['sub'];
        // final userName = payloadMap['name'];
        // final userEmail = payloadMap['email'];
        await _cacheService.writeCache(key: "customerId", value: _customerId);
        // await cacheService.writeCache(key: "userName", value: userName);
        // await cacheService.writeCache(key: "userEmail", value: userEmail);
        // scopeNotifier.addTokenToScope(token: token);
        // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        //   behavior: SnackBarBehavior.floating,
        //   margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        //   content: Text("Login Success"),
        //   backgroundColor: Colors.green,
        // ));
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => const MainScreen()),
                (route) => false);
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return const ErrorAlert(
                mainText: 'Invalid OTP',
                subText: 'Please enter valid OTP',
              );
            });
      }
    } catch (error) {
      rethrow;
    }
  }
}
