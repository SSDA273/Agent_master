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
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_auth_otp_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_verify_notifier.dart';
import 'package:unitey_agent/extension/string_extension.dart';
import '../../generated/l10n.dart';
import '../../widgets/circular_indicator_widget.dart';

class UserOTPScreen extends StatefulWidget {
  const UserOTPScreen({Key? key,required this.mobileNumber,
  required this.customerId}) : super(key: key);
  final String mobileNumber;
  final String customerId;



  @override
  State<UserOTPScreen> createState() => _UserOTPScreenState();
}

class _UserOTPScreenState extends State<UserOTPScreen> {
  late final TextEditingController password;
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
    password = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    password.dispose();
    timer.cancel();
    super.dispose();
  }

  bool _isLoading = false;
  bool _isLoadingResend = false;

  @override
  Widget build(BuildContext context) {
    final verifyNotifier =
    Provider.of<CustomerVerifyNotifier>(context, listen: false);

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
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned(
                bottom: 60.h,
                right: 0,
                child: Image.asset(
                  ImageAssets.bg,
                  // width: 105,
                  // height: 147,
                  // color: Color.fromRGBO(38, 38, 38, 0.4),
                  // color:const Color(0xffFD5BAA),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppPadding.p12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(ImageAssets.otpIc,
                      height: 112.h,),
                    kSizedBox22,
                    Text(
                      S.of(context).confirmOTP,
                      textAlign: TextAlign.center,
                      style: getBoldStyle(
                          color: ColorManager.black, fontSize: FontSize.s20),
                    ),
                    kSizedBox5,
                    Text(
                      S.of(context).sentCodeTO,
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
                              color: ColorManager.grey3, fontSize: FontSize.s14),
                        ),
                        Text(' 0:$secondsRemaining',
                            style: getRegularStyle(
                                color: ColorManager.tertiary,
                                fontSize: FontSize.s14)),
                      ],
                    ),
                    kSizedBox22,
                    PinCodeTextField(
                        controller: password,
                        appContext: context,
                        length: 6,
                        obscureText: true,
                        showCursor: false,
                        autovalidateMode: AutovalidateMode.disabled,
                        autoDisposeControllers: false,
                        obscuringCharacter: "*",
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        animationType: AnimationType.fade,
                        cursorColor: ColorManager.primary,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(10),
                          fieldHeight: 54.h,
                          fieldWidth: 47.w,
                          activeColor: ColorManager.primary,
                          inactiveColor: ColorManager.grey5,
                          selectedColor: ColorManager.primary,
                          selectedFillColor:ColorManager.filledColor,
                          inactiveFillColor: ColorManager.filledColor,
                          activeFillColor:ColorManager.filledColor,
                        ),
                        enableActiveFill: true,
                        onChanged: (value){}),
                    // SizedBox(
                    //   width: double.infinity,
                    //   child: Wrap(
                    //     alignment: WrapAlignment.spaceEvenly,
                    //     // spacing: 30,
                    //     direction: Axis.horizontal,
                    //     // runSpacing: 10,
                    //     children: [
                    //       _otpTextField(context, true, one),
                    //       _otpTextField(context, false, two),
                    //       _otpTextField(context, false, three),
                    //       _otpTextField(context, false, four),
                    //       _otpTextField(context, false, five),
                    //       _otpTextField(context, false, six),
                    //     ],
                    //   ),
                    // ),
                    kSizedBox40,
                    Text(
                      widget.mobileNumber.maskNumber(widget.mobileNumber.length),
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
                              color: ColorManager.grey, fontSize: FontSize.s14),
                        ),

                        _isLoadingResend
                            ? const Padding(
                          padding:  EdgeInsets.only(left: 5.0),
                          child:  CircularIndicatorWidget(),
                        )
                            : Flexible(
                              child: TextButton(
                          onPressed: enableResend ? _resendCode : null,
                          child: Text(
                              S.of(context).resendOTP,
                              style: getBoldStyle(
                                  color:enableResend ? ColorManager.tertiary:ColorManager.grey5,
                                  fontSize: FontSize.s14),
                          ),
                        ),
                            ),
                      ],
                    ),
                    kSizedBox50,
                    _isLoading?const CircularIndicatorWidget():
                    GestureDetector(
                      onTap: () async{
                        setState(() {
                          _isLoading = true;
                        });

                        FocusManager.instance.primaryFocus!.unfocus();
                        await verifyNotifier.customerLogin(context: context, customerId: widget.customerId, otpNumber: password.text);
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
                          child: Text(S.of(context).confirm,
                              style: getBoldStyle(
                                  color: ColorManager.white, fontSize: FontSize.s16)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _resendCode() async {
    final sendOTP =
    Provider.of<CustomerAuthOTPNotifier>(context, listen: false);
    setState(() {
      _isLoadingResend = true;
    });
    await sendOTP.sendOTP(
        context: context,
        customerId: widget.customerId);
    password.clear();
    FocusManager.instance.primaryFocus!.unfocus();
    setState(() {
      _isLoadingResend = false;
      secondsRemaining = 60;
      enableResend = false;
    });
  }
}
