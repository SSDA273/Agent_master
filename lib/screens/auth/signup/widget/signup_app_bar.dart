import 'package:flutter/material.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/constants.dart';
import '../../../../constant/font_manager.dart';

class SignupAppBar extends StatelessWidget {
  const SignupAppBar({
    Key? key,
    required this.subTitle
  }) : super(key: key);
final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white10,
            child: Icon(
              Icons.arrow_back,
              color: ColorManager.black,
            ),
          ),
        ),
        kSizedW15,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sign Up",
              style: Theme.of(context)
                  .textTheme
                  .displaySmall!
                  .copyWith(color:ColorManager.primary, fontSize: FontSize.s28),
            ),
            kSizedBox2,
            Text(
              subTitle,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall!
                  .copyWith(color: ColorManager.grey1),
            ),
          ],
        ),
      ],
    );
  }
}
