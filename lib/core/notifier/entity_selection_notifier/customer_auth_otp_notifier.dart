
import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/entity_selection/customer_auth_otp_api.dart';

class CustomerAuthOTPNotifier extends ChangeNotifier {
  final CustomerAuthOTPAPI _authOTPAPI = CustomerAuthOTPAPI();

  Future<void> sendOTP({
    required BuildContext context,
    required String customerId,
  }) async {
    try {
      print("customer Id is $customerId");
      final otpData =  await _authOTPAPI.sendOTP(customerId: customerId);

      final message = otpData['message'];
      final statusCode = otpData['statusCode'];
      // final refreshToken = userData['refresh'];

      if (statusCode == 200) {
        final generatedOTP = otpData['result'];
        print("Sent OTP is $generatedOTP");
        print("Successfully generated");
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    }catch(error){
      rethrow;
    }}
}
