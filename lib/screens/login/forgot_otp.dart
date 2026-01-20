import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/auth/forgot/forgot_user_id_send_notifier.dart';
import 'package:unitey_agent/core/notifier/auth/forgot/forgot_verify_otp_notifier.dart';
import 'package:unitey_agent/core/notifier/customer/customer_profile_notifier.dart';
import 'package:unitey_agent/core/notifier/otp_generate_notifier.dart';
import 'package:unitey_agent/core/notifier/otp_validation_notifier.dart';
import 'package:unitey_agent/extension/string_extension.dart';
import 'package:unitey_agent/generated/l10n.dart';
import 'package:unitey_agent/screens/login/new_password_screen.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

class ForgotOTPScreen extends StatefulWidget {
  const ForgotOTPScreen(
      {Key? key, required this.mobileNumber, required this.userName})
      : super(key: key);
  final String mobileNumber, userName;

  @override
  State<ForgotOTPScreen> createState() => _ForgotOTPScreenState();
}

class _ForgotOTPScreenState extends State<ForgotOTPScreen> {
  late final TextEditingController otpNumber;
  int secondsRemaining = 30;
  bool enableResend = false;
  late Timer timer;

  @override
  void initState() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining != 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
      }
    });
    otpNumber = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    otpNumber.dispose();
    timer.cancel();
    super.dispose();
  }

  bool _isLoading = false;
  bool _isLoadingResend = false;

  @override
  Widget build(BuildContext context) {
    final otpValidation =
        Provider.of<ForgotVerifyOTPNotifier>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.adaptive.arrow_back,
            color: ColorManager.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top -
              AppBar().preferredSize.height,
          width: double.infinity,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppPadding.p12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      ImageAssets.otpIc,
                      height: 112.h,
                    ),
                    kSizedBox22,
                    Text(
                      "Confirm with OTP",
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s20),
                    ),
                    kSizedBox5,
                    Text(
                      "We have sent a verification code to\nyour number",
                      textAlign: TextAlign.center,
                      style: getRegularStyle(
                          color: ColorManager.black, fontSize: FontSize.s16),
                    ),
                    kSizedBox5,
                    enableResend
                        ? const SizedBox()
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "This code will expire in  ",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                              ),
                              Text('0:$secondsRemaining',
                                  style: getRegularStyle(
                                      color: ColorManager.tertiary,
                                      fontSize: FontSize.s14)),
                            ],
                          ),
                    kSizedBox22,
                    PinCodeTextField(
                        controller: otpNumber,
                        appContext: context,
                        length: 6,
                        obscureText: true,
                        showCursor: false,
                        autovalidateMode: AutovalidateMode.disabled,
                        autoDisposeControllers: false,
                        obscuringCharacter: "*",
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        animationType: AnimationType.fade,
                        cursorColor: ColorManager.primary,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(10),
                          fieldHeight: 54.h,
                          fieldWidth: 47.w,
                          activeColor: ColorManager.primary,
                          inactiveColor: Colors.transparent,
                          selectedColor: ColorManager.primary,
                          selectedFillColor: ColorManager.filledColor,
                          inactiveFillColor: ColorManager.filledColor,
                          activeFillColor: ColorManager.filledColor,
                        ),
                        enableActiveFill: true,
                        onChanged: (value) {}),
                    kSizedBox40,
                    Text(
                      widget.mobileNumber
                          .maskNumber(widget.mobileNumber.length),
                      style: getSemiBoldStyle(
                          color: ColorManager.grey, fontSize: FontSize.s18),
                    ),
                    kSizedBox5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          S.of(context).didNotReceived,
                          style: getRegularStyle(
                              color: ColorManager.grey3,
                              fontSize: FontSize.s14),
                        ),
                        _isLoadingResend
                            ? const Padding(
                                padding: EdgeInsets.only(left: 5.0),
                                child: CircularIndicatorWidget(),
                              )
                            : TextButton(
                                onPressed: enableResend ? _resendCode : null,
                                child: Text(
                                  S.of(context).resendOTP,
                                  style: getBoldStyle(
                                      color: enableResend
                                          ? ColorManager.tertiary
                                          : ColorManager.grey3,
                                      fontSize: FontSize.s14),
                                ),
                              ),
                      ],
                    ),
                    kSizedBox50,
                    _isLoading
                        ? const CircularIndicatorWidget()
                        : GestureDetector(
                            onTap: () async {
                              setState(() {
                                _isLoading = true;
                              });

                              FocusManager.instance.primaryFocus!.unfocus();
                              await otpValidation
                                  .validateOTP(
                                      context: context,
                                      otpNumber: otpNumber.text)
                                  .then((value) {
                                if (value == "Ok") {
                                  setState(() {
                                    _isLoading = false;
                                  });

                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              NewPasswordScreen(
                                                userName: widget.userName,
                                                mobileNumber: widget.mobileNumber,
                                              )));
                                }
                                setState(() {
                                  _isLoading = false;
                                });
                              });

                              setState(() {
                                _isLoading = false;
                              });
                            },
                            child: Container(
                              height: 46.h,
                              width: 161.w,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF7B3884),
                                    Color(0xffC34BD4),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text("Confirm",
                                    style: getBoldStyle(
                                        color: ColorManager.white,
                                        fontSize: FontSize.s16)),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
              Positioned(
                  bottom: 0, right: 0, child: Image.asset(ImageAssets.bg))
            ],
          ),
        ),
      ),
    );
  }

  void _resendCode() async {
    final otpGenerateNotifier =
        Provider.of<ForgotUserIDSendNotifier>(context, listen: false);
    setState(() {
      _isLoadingResend = true;
    });
    await otpGenerateNotifier.userIDSendOTP(
        context: context, userId: widget.userName);
    otpNumber.clear();
    FocusManager.instance.primaryFocus!.unfocus();
    setState(() {
      _isLoadingResend = false;
      secondsRemaining = 60;
      enableResend = false;
    });
  }
}
