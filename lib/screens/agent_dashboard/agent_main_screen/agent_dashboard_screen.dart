import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/models/recent_transactions_model/transaction_result_model.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_main_screen/widget/agent_bottom_recent_widget.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_main_screen/widget/agent_container_widget.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_main_screen/widget/agent_table_widget.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

import '../../../constant/api_const/app_api.dart';
import '../../../core/notifier/agent/agent_balance_notifier.dart';
import '../../../generated/l10n.dart';

class AgentDashBoardScreen extends StatefulWidget {
  const AgentDashBoardScreen({Key? key}) : super(key: key);

  @override
  State<AgentDashBoardScreen> createState() => _AgentDashBoardScreenState();
}

class _AgentDashBoardScreenState extends State<AgentDashBoardScreen> {
  bool iscollapse = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: ColorManager.primaryDark,
      body: Column(
        children: [
          //AppBar Widget
          Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p12),
                color: ColorManager.primaryDark,
                child: Consumer<EntityListNotifier>(
                    builder: (context, snapshot, _) {
                  return snapshot.isLoading
                      ? const CircularIndicatorWidget()
                      : Stack(
                          children: [
                            Center(
                              child: SafeArea(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: AppPadding.p8),
                                            child: ClipOval(
                                              child: Container(
                                                height: 100,
                                                width: 100,
                                                padding:
                                                    const EdgeInsets.all(3),
                                                color: ColorManager.white,
                                                child: ClipOval(
                                                  child: Image.network(
                                                    "${AppAPI.baseUrl}/files?key=${snapshot.getEntityList!.result!.profileImage ?? ""}",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          kSizedW30,
                                          VerticalDivider(
                                            color: ColorManager.grey3,
                                            width: 10,
                                          ),
                                          kSizedW10,
                                          Flexible(
                                            child: InkWell(
                                              onTap: () => Navigator.pushNamed(
                                                  context, agentTransactionRoute),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    S.of(context).yourTotalEarnings,
                                                    style: getRegularStyle(
                                                        color: ColorManager.grey3,
                                                        fontSize: FontSize.s14),
                                                  ),
                                                  Consumer<AgentBalanceNotifier>(
                                                      builder:
                                                          (context, snapshot, _) {
                                                    return snapshot.isLoading
                                                        ? const CircularIndicatorWidget()
                                                        : Text(
                                                            "${snapshot.getAccountBalance} AED",
                                                            style: getBoldStyle(
                                                              color: ColorManager
                                                                  .secondary,
                                                              fontSize:
                                                                  FontSize.s28,
                                                            ),
                                                          );
                                                  }),
                                                ],
                                              ),
                                            ),
                                          ),
                                          kSizedW15,
                                        ],
                                      ),
                                    ),
                                    kSizedBox10,
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: AppPadding.p6),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            S.of(context).welcomeAgent,
                                            style: getBoldStyle(
                                                color: ColorManager.grey2,
                                                fontSize: FontSize.s12),
                                          ),
                                          // kSizedBox5,
                                          Text(
                                            "${snapshot.getEntityList!.result!.firstName} ${snapshot.getEntityList!.result!.lastName}",
                                            style: getBoldStyle(
                                                color: ColorManager.white,
                                                fontSize: FontSize.s26),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -40.h,
                              right: 15,
                              child: Opacity(
                                opacity: 0.5,
                                child: SvgPicture.asset(
                                  ImageAssets.homeBgFrame,
                                  height: 130.h,
                                  // width: 105,
                                  // height: 147,
                                  // color: Color.fromRGBO(38, 38, 38, 0.4),
                                  // color:const Color(0xffFD5BAA),
                                ),
                              ),
                            ),
                          ],
                        );
                }),
              )),

          //Body Widget
          Expanded(
              flex: 5,
              child: Container(
                // padding: EdgeInsets.only( top: 40),
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius:const BorderRadius.only(
                    topLeft: Radius.circular(40.0),
                    topRight: Radius.circular(40.0),
                  ),
                ),
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          kSizedBox10,
                          const AgentContainerWidget(),
                          kSizedBox20,
                          const AgentTableWidget(),
                          kSizedBox20,
                          const AgentBottomRecentWidget(),
                          kSizedBox15,
                        ],
                      ),
                    ),
                    Align(
                        alignment: Alignment.bottomRight,
                        child: Image.asset(ImageAssets.bg)),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  void showExitPopup() {
    final CacheService cache = CacheService();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Text(
          'Signout of your account ?',
          style: getSemiBoldStyle(
              color: ColorManager.black3, fontSize: FontSize.s16),
        ),
        content: Text(
          'You will loose on your credentials once logged out.',
          style: getRegularStyle(
              color: ColorManager.grey3, fontSize: FontSize.s14),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "Cancel",
                style: getSemiBoldStyle(
                    color: ColorManager.primary, fontSize: FontSize.s16),
              )),
          TextButton(
              onPressed: () async {
                await cache.deleteCache(key: "aToken");
                Navigator.pushNamedAndRemoveUntil(
                    context, loginRoute, (route) => false);
              },
              child: Text(
                "Signout",
                style: getSemiBoldStyle(
                    color: ColorManager.primary, fontSize: FontSize.s16),
              )),
        ],
      ),
    ); //if showDialouge had returned null, then return false
  }
}







class RecentWidget extends StatelessWidget {
  const RecentWidget({
    Key? key,
    required this.transactionId,
    required this.type,
    required this.customerName,
    required this.date,
    required this.amount,
    required this.status,
  }) : super(key: key);
  final String type,customerName,transactionId;
  final DateTime date;
  final num amount;
  final bool status;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
              color: type == "Remittance" || type == "remittance"
                  ? ColorManager.secondary
                  : ColorManager.primary,
              borderRadius: BorderRadius.circular(10)),
          child: Center(
            child: Text(
              type == "Remittance" || type == "remittance"? "R" : "B",
              style: getSemiBoldStyle(
                  color: ColorManager.white, fontSize: FontSize.s16),
            ),
          ),
        ),
        kSizedW15,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              transactionId,
              style: getSemiBoldStyle(
                  color: ColorManager.grey3, fontSize: FontSize.s16),
            ),
            Text(
              customerName,
              style: getSemiBoldStyle(
                  color: ColorManager.grey3, fontSize: FontSize.s16),
            ),
            Text(
              DateFormat('MMM dd,yyyy hh:mm a')
                  .format(date.toLocal()),
              style: getSemiBoldStyle(color: ColorManager.grey3),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Text("customer send",
            // style: getRegularStyle(color: ColorManager.grey1),),
            Text(
              "AED ${amount.toStringAsFixed(2)}",
              style: getBoldStyle(
                  color: status == true
                      ? Colors.green
                      : ColorManager.red,
                  fontSize: FontSize.s16),
            ),
            Text(
              status == true ? "Success" : "Failed",
              style: getBoldStyle(
                  color: status == true
                      ? Colors.green
                      : ColorManager.red,
                  fontSize: FontSize.s16),
            ),
          ],
        ),
      ],
    );
  }
}


// class DashBoardTile extends StatelessWidget {
//   const DashBoardTile({
//     Key? key,
//
//   }) : super(key: key);
//   final String text;
//   final IconData icon;
//   final void Function()? onTap;
//   final Color color;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       splashColor: Colors.transparent,
//       highlightColor: Colors.transparent,
//       child: Row(
//         children: [
//           CircleAvatar(
//             backgroundColor:color.withOpacity(0.12),
//             radius: 20,
//             child: Icon(icon,
//             color: color,),
//           ),
//           kSizedW10,
//           Text(text,
//           style: getSemiBoldStyle(color: ColorManager.black,
//           fontSize: FontSize.s14),),
//           Spacer(),
//            Container(
//               height: 30,
//               width: 30,
//               decoration: BoxDecoration(
//                 color: ColorManager.grey5.withOpacity(0.4),
//                 borderRadius: BorderRadius.circular(10)
//               ),
//               child: Icon(Icons.arrow_forward_ios,
//               color: ColorManager.black,
//               size: 12,),
//             ),
//
//         ],
//       ),
//     );
//   }
// }
