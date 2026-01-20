import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/gieom/gieom_token_notifier.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_main_screen/agent_dashboard_screen.dart';
import 'package:unitey_agent/screens/auth/signup/emirates_upload_screen.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

import '../../../../generated/l10n.dart';

class AgentContainerWidget extends StatelessWidget {
  const AgentContainerWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85.h,
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          kSizedW15,
          Expanded(
            child: DashBoardGridWidget(
              text: S
                  .of(context)
                  .transactionHistory,
              onTap: () =>
                  Navigator.pushNamed(
                      context, customerTransactionRoute),
              icon: Icons.history,
              color: ColorManager.primary,
            ),
          ),
          kSizedW15,
          Expanded(
            child: DashBoardGridWidget(
              text: S
                  .of(context)
                  .newTransaction,
              onTap: () =>
                  Navigator.pushNamed(
                      context, selectEntityRoute),
              icon: Icons.payments,
              color: ColorManager.primary,
            ),
          ),
          kSizedW15,
          // Expanded(
          //   child: DashBoardGridWidget(
          //     text: "Customer Signup",
          //     onTap: () {
          //       showDialog(
          //         context: context,
          //         barrierDismissible: false,
          //         builder: (BuildContext context) {
          //           return const CircularIndicatorWidget();
          //         },
          //       );
          //       context.read<GieomTokenNotifier>().generateGieomToken(
          //           context: context).then((_) {
          //         Navigator.pop(context);
          //         Navigator.push(context, MaterialPageRoute(
          //             builder: (context) => const EmiratesUploadScreen()));
          //       });
          //     }, icon: Icons.supervised_user_circle_outlined,
          //     color: ColorManager.primary,
          //   ),
          // ),
          // kSizedW15,
        ],
      ),
    );
  }
}

class DashBoardGridWidget extends StatelessWidget {
  const DashBoardGridWidget({
    required this.onTap,
    required this.icon,
    required this.text,
    required this.color,
    Key? key,
  }) : super(key: key);
  final String text;
  final IconData icon;
  final void Function()? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding:const EdgeInsets.symmetric(horizontal: AppPadding.p12),
        decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 35,
              color: color,
            ),
            kSizedBox5,
            Text(
              text,
              textAlign: TextAlign.center,
              style: getSemiBoldStyle(
                  color: ColorManager.black, fontSize: FontSize.s14),
            ),
          ],
        ),
      ),
    );
  }
}
