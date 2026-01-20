import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/core/api/auth/reset_pin/reset_pin_api.dart';
import 'package:unitey_agent/screens/agent_dashboard/reset_otp_screen.dart';

class ResetPinNotifier extends ChangeNotifier {
  final ResetPinAPI _resetPinAPI = ResetPinAPI();
  bool _isLoading = false;
  bool get getIsLoading => _isLoading;

  Future<void> resetPin({
    required BuildContext context,
    required String newPin,
    required String currentPin,
  }) async {
    try {
      _isLoading =true;
      notifyListeners();
      final otpData = await _resetPinAPI.setNewPain(
        newPin: newPin,
        currentPin: currentPin
      );
      final message = otpData['message'];
      final statusCode = otpData['statusCode'];
      if (statusCode == 200) {
        _isLoading =false;
        notifyListeners();
        final mobileNumber = otpData['result']['mobileNumber'];
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ResetOTPScreen(
          mobileNumber:mobileNumber,
          newPassword: newPin,
          currentPassword: currentPin,
        )));
      } else {
        _isLoading =false;
        notifyListeners();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message),
        backgroundColor: ColorManager.red,));
      }
    } catch (error) {
      _isLoading =false;
      notifyListeners();
      rethrow;
    }
  }
}
