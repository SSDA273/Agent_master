import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/screens/auth/signup/widget/signup_app_bar.dart';
import 'package:unitey_agent/screens/widgets/button_widget.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

import '../../../constant/values_manger.dart';
import '../../../core/notifier/gieom/gieom_face_match_notifier.dart';
import '../../../core/notifier/gieom/gieom_liveness_notifier.dart';
import '../../widgets/bottom_shukria_logo.dart';
import 'camera_screen.dart';
import 'sign_up_screen.dart';
import 'face_match_camera.dart';

class VerificationInfoScreen extends HookWidget {
  const VerificationInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final buttonText = useState<String>("Next");
    final liveness = useState<String>("");
    final faceMatch = useState<String>("");
    final isLoading = useState<bool>(false);
    final videoFile = useState<XFile?>(null);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding:  const EdgeInsets.symmetric(horizontal: AppPadding.p12),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SignupAppBar(subTitle: "ID Verification",),
                    kSizedBox25,
                    videoFile.value == null
                        ? SizedBox(
                            height: 100,
                            child: Image.network(
                                "https://thumbs.dreamstime.com/b/id-card-icon-vector-identity-tag-vector-illustration-symbol-driver-licence-logo-id-card-icon-vector-identity-tag-vector-152536266.jpg"))
                        : Column(
                            children: [
                              const Icon(
                                Icons.verified_user,
                                size: 100,
                                color: Colors.green,
                              ),
                              kSizedBox10,
                              Text(
                                "Verification Completed",
                                style: getBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s24),
                              )
                            ],
                          ),
                    kSizedBox25,
                    videoFile.value == null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ID Verification",
                                style: getBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s18),
                              ),
                              kSizedBox10,
                              Text(
                                "On the next screen, we will ask you to upload a real-time video that can be verified against the photo on customer Emirates ID.",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                                textAlign: TextAlign.justify,
                              ),
                              kSizedBox25,
                              Text(
                                "Note:",
                                style: getBoldStyle(
                                    color: ColorManager.black,
                                    fontSize: FontSize.s18),
                              ),
                              kSizedBox5,
                              Text(
                                "• Instruction will appear on the bottom of the screen.",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                                textAlign: TextAlign.justify,
                              ),
                              kSizedBox5,
                              Text(
                                "• Please stand facing a light source.",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                                textAlign: TextAlign.justify,
                              ),
                              kSizedBox5,
                              Text(
                                "• Recording will automatically dispose after 15 sec.",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Emirates Id",
                                    style: getRegularStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s20),
                                  ),
                                  kSizedW5,
                                  const Icon(
                                    Icons.verified,
                                    color: Colors.green,
                                  ),
                                ],
                              ),
                              kSizedBox15,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Liveness Test",
                                    style: getRegularStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s20),
                                  ),
                                  kSizedW5,
                                  liveness.value == 'Success'
                                      ? const Icon(
                                          Icons.verified,
                                          color: Colors.green,
                                        )
                                      : Icon(Icons.pending,
                                          color: ColorManager.red),
                                ],
                              ),
                              kSizedBox15,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Face Match",
                                    style: getRegularStyle(
                                        color: ColorManager.black,
                                        fontSize: FontSize.s20),
                                  ),
                                  kSizedW5,
                                  faceMatch.value == 'Success'
                                      ? const Icon(
                                          Icons.verified,
                                          color: Colors.green,
                                        )
                                      : Icon(Icons.gpp_bad,
                                          color: ColorManager.red),
                                ],
                              ),
                            ],
                          ),
                    kSizedBox71,
                    isLoading.value
                        ? const CircularIndicatorWidget()
                        : ButtonWidget(
                            //if video file is empty and liveness is not success
                            onPressed: videoFile.value == null ||
                                    liveness.value != 'Success'
                                ? () async {
                                    videoFile.value = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const CameraScreen()));
                                    if (videoFile.value != null) {
                                      isLoading.value = true;
                                      buttonText.value = "Next";
                                      await context
                                          .read<GieomLivenessNotifier>()
                                          .checkLiveness(
                                              context: context,
                                              isIos: Platform.isIOS,
                                              video: videoFile.value!)
                                          .then((value) {
                                        if (value != null) {
                                          isLoading.value = false;
                                          liveness.value = 'Success';
                                        } else {
                                          //Todo: remove when testing finish
                                          // liveness.value = 'Success';
                                          // buttonText.value = "Next";
                                          // isLoading.value = false;

                                          buttonText.value = "Retry";
                                          isLoading.value =false;
                                        }
                                      });
                                    }
                                  }
                                : liveness.value == 'Success' &&
                                        faceMatch.value != 'Success'
                                    ? () async {
                                        await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        const FaceMatchCamera()))
                                            .then((value) async {
                                          if (value != null) {
                                            isLoading.value = true;
                                            final imageForUpload =
                                                File(value.path).readAsBytesSync();
                                            await context
                                                .read<GieomFaceMatchNotifier>()
                                                .checkFaceMatch(
                                                    context: context,
                                                    image: base64Encode(
                                                        imageForUpload))
                                                .then((response) {
                                              if (response != null) {
                                                isLoading.value = false;
                                                faceMatch.value = 'Success';
                                                buttonText.value = "Next";
                                              } else {
                                                buttonText.value = "Retry";
                                                isLoading.value = false;
                                              }
                                            });
                                          }
                                        });
                                      }
                                    : faceMatch.value == 'Success'
                                        ? () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        const SignupScreen()));
                                          }
                                        : () {
                                            print("Liveness ReTesting");
                                          },
                            text: buttonText.value)
                  ],
                ),
              ),
            ),
            const BottomShukriaLogoWidget(),
          ],
        ),
      ),
    );
  }
}

