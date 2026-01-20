import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/core/api/auth/reset_pin/reset_otp_api.dart';

class ResetOTPNotifier extends ChangeNotifier {
  final ResetOTPAPI _resetOTPAPI = ResetOTPAPI();

  Future<void> resetOTP({
    required BuildContext context,
    required String newPin,
    required String otp,
    required String currentPin,
  }) async {
    try {
      final otpData = await _resetOTPAPI.getResetOTP(
          currentPin: currentPin, otp: otp, newPin: newPin);
      final message = otpData['message'];
      final statusCode = otpData['statusCode'];
      if (statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Password Changed"),
          backgroundColor: Colors.green,
        ));
        Navigator.pushNamedAndRemoveUntil(context, loginRoute, (route) => false);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (error) {
      rethrow;
    }
    return null;
  }
}
