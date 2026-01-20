import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/auth/reset_pin/reset_pin_notifier.dart';
import 'package:unitey_agent/generated/l10n.dart';
import 'package:unitey_agent/screens/agent_dashboard/reset_otp_screen.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import 'package:unitey_agent/widgets/custom_button.dart';

class ChangePinScreen extends HookWidget {
  const ChangePinScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentPin = useTextEditingController();
    final newPin = useTextEditingController();
    final rePin = useTextEditingController();
    final newPasswordFocus = useFocusNode();
    final rePasswordFocus = useFocusNode();
    final formKey = useMemoized(() => GlobalKey<FormState>());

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
          "Reset Password",
          style: getSemiBoldStyle(
              color: ColorManager.black, fontSize: FontSize.s18),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.p16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kSizedBox24,
                Text(
                  "Enter Current Password",
                  style: getBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s20),
                ),
                kSizedBox10,
                PinCodeTextField(
                    controller: currentPin,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).pleaseEnterTheValue;
                      }
                      return null;
                    },
                    onCompleted: (_) {
                      FocusManager.instance.primaryFocus
                          ?.requestFocus(newPasswordFocus);
                    },
                    onChanged: (value) {}),
                kSizedBox35,
                Text(
                  "Enter New Password",
                  style: getBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s20),
                ),
                kSizedBox10,
                PinCodeTextField(
                  controller: newPin,
                  focusNode: newPasswordFocus,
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
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).pleaseEnterTheValue;
                    }
                    return null;
                  },
                  enableActiveFill: true,
                  onCompleted: (_) {
                    FocusManager.instance.primaryFocus
                        ?.requestFocus(rePasswordFocus);
                  },
                  onChanged: (String value) {},
                ),
                kSizedBox25,
                Text(
                  "Re-enter New Password",
                  style: getBoldStyle(
                      color: ColorManager.black, fontSize: FontSize.s20),
                ),
                kSizedBox10,
                PinCodeTextField(
                    controller: rePin,
                    focusNode: rePasswordFocus,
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).pleaseEnterTheValue;
                      }
                      return null;
                    },
                    enableActiveFill: true,
                    onChanged: (value) {}),
                kSizedBox35,
                Consumer<ResetPinNotifier>(builder: (context, snapshot, _) {
                  return snapshot.getIsLoading?const CircularIndicatorWidget():Center(
                    child: CustomButton(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        if(newPin.text != rePin.text){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter same password each field"),backgroundColor: ColorManager.red,));
                        }else{
                          await snapshot.resetPin(
                              context: context,
                              newPin: newPin.text,
                              currentPin: currentPin.text);
                        }

                      }
                    },
                    width: 169.w,
                    text: 'Update'),
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
