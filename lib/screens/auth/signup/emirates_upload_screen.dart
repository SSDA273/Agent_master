import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/gieom/get_gieom_instruction_notifier.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_fetch_notifier.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_process_notifier.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_upload_back_notifier.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_upload_front_notifier.dart';
import 'package:unitey_agent/screens/auth/signup/verification_info_screen.dart';
import 'package:unitey_agent/screens/auth/signup/widget/custom_dotted_widget.dart';
import 'package:unitey_agent/screens/auth/signup/widget/signup_app_bar.dart';
import 'package:unitey_agent/screens/widgets/bottom_shukria_logo.dart';
import 'package:unitey_agent/screens/widgets/button_widget.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import '../../../constant/asset_manager.dart';
import '../../../core/notifier/beneficiary/upload_beneficiary_image_notifier.dart';

class EmiratesUploadScreen extends HookWidget {
  const EmiratesUploadScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final frontImage = useState<File?>(null);
    final backImage = useState<File?>(null);
    final isFrontLoading = useState<bool>(false);
    final isBackLoading = useState<bool>(false);
    final isLoading = useState<bool>(false);
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top,
          width: double.infinity,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric( horizontal: AppPadding.p16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SignupAppBar(
                      subTitle:  "Upload customer Emirates ID",
                    ),
                    kSizedBox25,
                    CustomDottedWidget(
                      isFront: true,
                      image: frontImage,
                      isLoading: isFrontLoading,
                      onTap: () {
                        showBottomSheet(
                          isFront: true,
                          frontImage: frontImage,
                          backImage: backImage,
                          isBackLoading: isBackLoading,
                          isFrontLoading: isFrontLoading,
                          context: context,
                        );
                      },
                    ),
                    kSizedBox20,
                    CustomDottedWidget(
                      isFront: false,
                      image: backImage,
                      isLoading: isBackLoading,
                      onTap: () {
                        showBottomSheet(
                          isFront: false,
                          frontImage: frontImage,
                          backImage: backImage,
                          isBackLoading: isBackLoading,
                          isFrontLoading: isFrontLoading,
                          context: context,
                        );
                      },
                    ),
                    kSizedBox18,
                    Center(
                      child: isLoading.value
                          ? Column(
                              children: [
                                const CircularIndicatorWidget(),
                                kSizedBox5,
                                const Text(
                                    "Please wait unlit the processing finish..")
                              ],
                            )
                          : ButtonWidget(
                              onPressed: () async {
                                if (frontImage.value != null &&
                                    backImage.value != null) {
                                  isLoading.value = true;
                                  await Provider.of<GieomProcessNotifier>(
                                          context,
                                          listen: false)
                                      .processGieom(context: context)
                                      .then((_) {
                                    Provider.of<GieomFetchNotifier>(context,
                                            listen: false)
                                        .getDetails(context: context)
                                        .then((_) {
                                      context
                                          .read<GetGieomInstructionNotifier>()
                                          .getDetails(context: context)
                                          .then((_) {
                                        isLoading.value = false;

                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const VerificationInfoScreen()));
                                      });
                                    });
                                  });
                                  //Todo: Whenever client says they want emirates Id to backend
                                  // await fileUpload.uploadImage(
                                  //     context: context,
                                  //     image: frontImage.value!,
                                  //     type: "emirates");
                                  //
                                  // await fileUpload.uploadImage(
                                  //     context: context,
                                  //     image: backImage.value!,
                                  //     type: "emirates");

                                  //   isLoading.value = false;
                                } else {
                                  showSnackBar(
                                      context: context,
                                      text:
                                          "Please upload the two side of your Emirates ID");
                                }
                              },
                              text: "Confirm"),
                    )
                  ],
                ),
              ),
              const BottomShukriaLogoWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Future showBottomSheet(
      {required bool isFront,
      required BuildContext context,
      required ValueNotifier frontImage,
      isFrontLoading,
      backImage,
      isBackLoading}) {
    return showModalBottomSheet(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        context: context,
        builder: (context) {
          return SizedBox(
            height: 214.h,
            child: Column(
              children: [
                kSizedBox15,
                Container(
                  height: 4.h,
                  width: 42.w,
                  decoration: BoxDecoration(color: ColorManager.grey4),
                ),
                kSizedBox25,
                InkWell(
                  onTap: () async {
                    await pickImage(ImageSource.camera).then((image) async {
                      if (image != null) {
                        Navigator.pop(context);
                        final imageTemporary = File(image.path);
                        final imageForUpload =
                            File(image.path).readAsBytesSync();
                        if (isFront) {
                          frontImage.value = imageTemporary;
                          isFrontLoading.value = true;
                          await context
                              .read<GieomUploadFrontNotifier>()
                              .uploadFrontImage(
                                  context: context,
                                  base64Image: base64Encode(imageForUpload));
                          isFrontLoading.value = false;
                        } else {
                          backImage.value = imageTemporary;
                          isBackLoading.value = true;
                          await context
                              .read<GieomUploadBackNotifier>()
                              .uploadBackImage(
                                  context: context,
                                  base64Image: base64Encode(imageForUpload));
                          isBackLoading.value = false;
                        }
                      }
                    });
                  },
                  child: Container(
                    height: 57,
                    width: 328.w,
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: ColorManager.grey5)),
                    child: Row(
                      children: [
                        SvgPicture.asset(ImageAssets.scan),
                        kSizedW15,
                        Text(
                          "Scan to upload your ID",
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: const Color(0xFF333333)),
                        ),
                      ],
                    ),
                  ),
                ),
                kSizedBox18,
                InkWell(
                  onTap: () {
                    pickImage(ImageSource.gallery);
                  },
                  child: Container(
                    height: 57,
                    width: 328.w,
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: ColorManager.grey5)),
                    child: Row(
                      children: [
                        SvgPicture.asset(ImageAssets.upload),
                        kSizedW15,
                        Text(
                          "Upload from the gallery",
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: const Color(0xFF333333)),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }
}
