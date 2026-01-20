import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import '../../../../../constant/app_routes.dart';

class CircleAddWidget extends StatelessWidget {

  const CircleAddWidget({Key? key,})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        Navigator.pushNamed(context, addBeneficiaryRoute);
      },
      child: Padding(
        padding: const EdgeInsets.only(right:AppPadding.p20),
        child: Column(
          children: [
            DottedBorder(
              borderType: BorderType.Circle,
              color: ColorManager.quaternary,
              dashPattern:const  [5,8],
              padding:const EdgeInsets.all(5),
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: ColorManager.quaternary,
                child: Icon(Icons.add,
                color: ColorManager.white,),
              ),
            ),
            kSizedBox8,
            Text("Add New",
                textAlign: TextAlign.center,
                style: getSemiBoldStyle(color: ColorManager.grey))
          ],
        ),
      ),
    );
  }
}
