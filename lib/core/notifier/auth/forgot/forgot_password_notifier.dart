import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/core/api/auth/forgot/forgot_password_api.dart';

class ForgotPasswordNotifier extends ChangeNotifier {
  final ForgotPasswordAPI _passwordAPI = ForgotPasswordAPI();
  bool _isLoading = false;

  bool get getIsLoading => _isLoading;

  Future<void> changeUserPassword({
    required BuildContext context,
    required String userName,
    required String mobileNumber,
    required String newPassword,
  }) async {
    try {
      _isLoading =true;
      notifyListeners();
      final otpData = await _passwordAPI.setNewPassword(
        userName: userName,
        mobileNumber: mobileNumber,
        newPassword: newPassword,
      );
      final message = otpData['message'];
      final statusCode = otpData['statusCode'];
      if (statusCode == 200) {
        _isLoading =false;
        notifyListeners();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Password Changed"),
          backgroundColor: Colors.green,
        ));
        Navigator.pushNamedAndRemoveUntil(context, loginRoute, (route) => false);
      } else {
        _isLoading =false;
        notifyListeners();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (error) {
      _isLoading =false;
      notifyListeners();
      rethrow;
    }}
}
