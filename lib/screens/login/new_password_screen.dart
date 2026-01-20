import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/auth/forgot/forgot_password_notifier.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import 'package:unitey_agent/widgets/custom_button.dart';

import '../../constant/font_manager.dart';

class NewPasswordScreen extends HookWidget {
  const NewPasswordScreen({Key? key,
    required this.userName,
    required this.mobileNumber,
  }) : super(key: key);

  final String mobileNumber, userName;

  @override
  Widget build(BuildContext context) {
    final newPin = useTextEditingController();
    final rePin = useTextEditingController();
    final passwordFocus = useFocusNode();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.adaptive.arrow_back,
              color: ColorManager.black,
            )),
        leadingWidth: 30,
        centerTitle: false,
        title: Text(
          "Change Password",
          style: getSemiBoldStyle(
              color: ColorManager.black, fontSize: FontSize.s18),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              kSizedBox24,
              Text(
                "Enter New Password",
                style: getBoldStyle(
                    color: ColorManager.black, fontSize: FontSize.s20),
              ),
              kSizedBox10,
              PinCodeTextField(
                  controller: newPin,
                  // focusNode: passwordFocus,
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
                    selectedFillColor: ColorManager.filledColor,
                    inactiveFillColor: ColorManager.filledColor,
                    activeFillColor: ColorManager.filledColor,
                  ),
                  enableActiveFill: true,
                  onChanged: (value) {}),
              kSizedBox35,
              Text(
                "Re-enter New Password",
                style: getBoldStyle(
                    color: ColorManager.black, fontSize: FontSize.s20),
              ),
              kSizedBox10,
              PinCodeTextField(
                  controller: rePin,
                  // focusNode: passwordFocus,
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
                    selectedFillColor: ColorManager.filledColor,
                    inactiveFillColor: ColorManager.filledColor,
                    activeFillColor: ColorManager.filledColor,
                  ),
                  enableActiveFill: true,
                  onChanged: (value) {}),
              kSizedBox35,
              Consumer<ForgotPasswordNotifier>(
                builder: (context, snapshot,_) {
                  return snapshot.getIsLoading?const CircularIndicatorWidget():Center(
                      child: CustomButton(onTap: () async{
                        if(newPin.text != rePin.text){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter same password"),
                          backgroundColor: ColorManager.red,));
                        }else{
                          await snapshot.changeUserPassword(
                              context: context,
                              userName: userName,
                              mobileNumber: mobileNumber,
                              newPassword:newPin.text );
                        }

                      }, width: 169.w, text: 'Update'));
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}
