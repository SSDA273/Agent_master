import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/auth/forgot/forgot_verify_otp_api.dart';
import 'package:unitey_agent/widgets/error_alert.dart';

class ForgotVerifyOTPNotifier extends ChangeNotifier {
  final ForgotVerifyOTPAPI _forgotVerifyOTPAPI = ForgotVerifyOTPAPI();

  Future<String?> validateOTP({
    required BuildContext context,
    required String otpNumber,
  }) async {
    try {
      final otpData = await _forgotVerifyOTPAPI.validateOTP(otpNumber: otpNumber);
      final statusCode=otpData['statusCode'];
      if (statusCode == 200) {
        print("Successfully Validated");
        return "Ok";
        // Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
      } else {
        showDialog(
          context: context,
          builder: (context) {
            return const ErrorAlert(
              mainText: 'Invalid OTP',
              subText: 'Please enter valid OTP',
            );
          },
        );
      }
    } catch (error) {
      rethrow;
    }
    return null;
  }
}
