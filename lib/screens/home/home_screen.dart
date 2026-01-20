import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/screens/home/widgets/first_ads_widget.dart';
import 'main/main_bills/main_bills_widget.dart';
import 'main/main_card/main_card_widget.dart';
import 'main/main_international_recharge/main_international_recharge.dart';
import 'main/main_money/main_money_transfer_widget.dart';
import 'main/shortcut_widgets.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);
  final dataKey = GlobalKey();
  final sendKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SingleChildScrollView(
        // controller: scrollController,
        child: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Main Balance and Card Widget
              const MainCardWidget(),
              //Shortcut Widgets
              // ShortcutWidget(
              //   payKey: dataKey,
              //   sendKey: sendKey,
              // ),
              //Main Money Transfer Widget
              MainMoneyTransferWidget(
                key: sendKey,
              ),
              //Ads 1 Widget
              // const FirstAdsWidget(
              //   height: 101,
              //   image: "assets/images/adsBanner.png",
              // ),
              // Latest Exchange Houses List
              // const MainLatestExchanges(),
              // //People Widget
              //  MainPeopleWidget(),
              //Ads 2 Widget
              // const FirstAdsWidget(
              //   height: 226,
              //   image: "assets/images/food.jpg",
              // ),
              //Bills Widget
              MainBillsWidget(
                key: dataKey,
              ),



              const MainIndianRechargeWidget(),
              

              //Invite Friend
              // const MainInviteWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
