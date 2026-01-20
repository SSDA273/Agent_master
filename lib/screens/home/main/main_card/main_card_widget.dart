import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_transaction_screen.dart';
import 'package:unitey_agent/screens/home/main/main_card/widgets/app_bar_widget.dart';
import 'package:unitey_agent/screens/home/main/main_card/widgets/balance_widget.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import '../../../../core/notifier/account_details_notifier.dart';
import '../../../../generated/l10n.dart';
import 'widgets/custom_card_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainCardWidget extends StatelessWidget {
  const MainCardWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          height: 80.h,
          decoration: const BoxDecoration(
            color: Color(0xff2f1733),
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(40),
              bottomLeft: Radius.circular(40),
            ),
          ),
        ),
        // Positioned(
        //   top: 65.h,
        //   right: 70,
        //   // top: 141,
        //   // left: 213,
        //   child: Opacity(
        //     opacity: 0.5,
        //     child: SvgPicture.asset(
        //       ImageAssets.homeBgFrame,
        //       height: 150,
        //       // width: 105,
        //       // height: 147,
        //       // color: Color.fromRGBO(38, 38, 38, 0.4),
        //       // color:const Color(0xffFD5BAA),
        //     ),
        //   ),
        // ),
        SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              //App Bar Widget
              const AppBarWidget(),
              //Balance Widget
              // Consumer<AccountDetailsNotifier>(builder: (context, snapshot, child) {
              //   return snapshot.isLoading == true
              //       ? const Center(
              //       child: CircularIndicatorWidget())
              //       :  InkWell(
              //     onTap: (){
              //       Navigator.push(context, MaterialPageRoute(builder: (context)=>const AgentTransactionScreen()));
              //       // Navigator.push(context, MaterialPageRoute(builder: (context)=>const RecentTransactionScreen()));
              //     },
              //         child: BalanceWidget(
              //         text: S.of(context).availableBalance,
              //         subText: "${snapshot.getAccountDetailsModel!.result!.data.accountBalance} ${snapshot.getAccountDetailsModel!.result!.data.accountBalanceCurrency}",
              //     ),
              //       );
              //   }
              // ),
              // kSizedBox16,
              // Divider(
              //   color: ColorManager.primary,
              //   height: 2,
              // ),
              // kSizedBox12,
              // BalanceWidget(
              //   text: "Shukriya wallet",
              //   subText: "40 points",
              //   style: getBoldStyle(
              //     color: ColorManager.white,
              //     fontSize: FontSize.s22,
              //   ),
              // ),
              kSizedBox25,
              //Card Widget
              // const CardWidget(),
              kSizedBox16
            ],
          ),
        ),
      ],
    );
  }
}
