import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../constant/asset_manager.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/constants.dart';
import '../../../../constant/font_manager.dart';
import '../../../../constant/style_manager.dart';
import '../../../../constant/values_manger.dart';
import '../../../../widgets/circular_indicator_widget.dart';

class CustomDottedWidget extends StatelessWidget {
  const CustomDottedWidget({
    Key? key,
    required this.image,
    required this.isLoading,
    required this.onTap,
    required this.isFront,
  }) : super(key: key);

  final ValueNotifier<File?> image;
  final ValueNotifier<bool> isLoading;
  final Function() onTap;
  final bool isFront;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
        color: ColorManager.grey4,
        strokeWidth: 2,
        dashPattern: const [10, 9],
        borderType: BorderType.RRect,
        radius: const Radius.circular(24),
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: 157.h,
            padding: EdgeInsets.symmetric(
                vertical: image.value != null
                    ? AppPadding.p6.h
                    : AppPadding.p24.h,
                horizontal: image.value != null
                    ? AppPadding.p6.h
                    : AppPadding.p12),
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: image.value != null
                    ? null
                    : const Color(0xFFFD5BAA).withOpacity(0.08)),
            child: isLoading.value
                ? const CircularIndicatorWidget()
                : image.value != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.file(
                image.value!,
                fit: BoxFit.cover,
              ),
            )
                : Column(
              children: [
                SvgPicture.asset(
                  ImageAssets.uploadIc,
                ),
                kSizedBox16,
                Text(
                  "Upload the ${isFront?"front":"back"} of customer ID",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: ColorManager.tertiary),
                ),
                Text(
                  "Max File Size: 20MB",
                  style: getRegularStyle(
                      color: const Color(0xFF9F97A0),
                      fontSize: FontSize.s14),
                )
              ],
            ),
          ),
        ));
  }
}
