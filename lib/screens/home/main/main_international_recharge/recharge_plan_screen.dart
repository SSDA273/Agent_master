import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';

import '../../../../constant/asset_manager.dart';
import '../../../../core/notifier/bill/international/intenational_plan_notifier.dart';
import '../../../../provider/international_bill_selector.dart';

class RechargePlanScreen extends HookWidget {
  RechargePlanScreen({Key? key}) : super(key: key);
  List<Tab> tabs = [];

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      tabs = [];
      final planNotifier =
          Provider.of<InternationalPlanNotifier>(context, listen: false);

      //here we take all plan names
      var categoryList = planNotifier.getPlanModel!.result!.map((e) {
        return e.planTabName;
      }).toList();

      //here we add new sorted plan to TAB list
      for (var field in categoryList.toSet()) {
        tabs.add(Tab(
          text: field,
          // child: Text(field),
        ));
      }
    });
    final planNotifier =
        Provider.of<InternationalPlanNotifier>(context, listen: false);
    final selectedBill =
        Provider.of<InternationalBillSelector>(context, listen: false);
    return DefaultTabController(
      length: tabs.length,
      initialIndex: 0,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            // centerTitle: false,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back,
                color: ColorManager.black,
              ),
            ),
            title: Text(
              'Select Your Plan',
              style: getBoldStyle(
                  color: ColorManager.black, fontSize: FontSize.s16),
            ),
            bottom: PreferredSize(
                preferredSize: Size.fromHeight(30.h),
                child: planNotifier.getPlanModel!.result!.isEmpty
                    ? Center(
                        child: Text(
                          "Plans not available",
                          style: getBoldStyle(
                              color: ColorManager.red, fontSize: FontSize.s16),
                        ),
                      )
                    : Container(
                        height: 27.h,
                        margin: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p6, vertical: AppPadding.p6),
                        decoration: BoxDecoration(
                          color: ColorManager.grey5.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(
                            25.0,
                          ),
                        ),
                        child: TabBar(
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                25.0,
                              ),
                              color: ColorManager.primary,
                            ),
                            labelColor: Colors.white,
                            unselectedLabelColor: Colors.black,
                            isScrollable: true,
                            // unselectedLabelColor: Colors.white.withOpacity(0.3),
                            // indicatorColor: Colors.white,
                            tabs: tabs),
                      )),
          ),
          body: TabBarView(
              children: tabs.map((e) {
            return Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                      children: planNotifier.getPlanModel!.result!.map((f) {
                    if (f.planTabName == e.text) {
                      return InkWell(
                        onTap: () {
                          selectedBill.selectPlan(f);
                          Navigator.pop(context, f.amount);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(AppPadding.p8),
                          margin: const EdgeInsets.symmetric(
                              horizontal: AppMargin.m10),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: ColorManager.grey4,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width:70.w,
                                padding: const EdgeInsets.all(AppPadding.p6),
                                decoration: BoxDecoration(
                                    border:
                                        Border.all(color: ColorManager.primary),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Column(
                                  children: [
                                    RichText(
                                        text: TextSpan(
                                            text: '₹ ',
                                            style: getBoldStyle(
                                                color: ColorManager.black,
                                                fontSize: FontSize.s16),
                                            children: [
                                          TextSpan(
                                            text: f.amount,
                                            style: getBoldStyle(
                                                color: ColorManager.primary,
                                                fontSize: FontSize.s18),
                                          )
                                        ])),
                                    SizedBox(
                                      width: 40.w,
                                      child: Divider(
                                        height: 10,
                                        color: ColorManager.grey4,
                                        thickness: 2,
                                      ),
                                    ),
                                    Text(
                                      "Validity",
                                      style: getRegularStyle(
                                          color: ColorManager.grey),
                                    ),
                                    Text("${f.planValidity} Days")
                                  ],
                                ),
                              ),
                              kSizedW10,
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    f.planDescription.contains("Talktime")?kSizedBox:Text(
                                      "Talktime: ${f.talkTime}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      f.planDescription,
                                      maxLines: 3,
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                      );
                    } else {
                      return kSizedBox;
                    }
                  }).toList()),
                ),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: Image.asset(ImageAssets.billsBg)),
              ],
            );
          }).toList())),
    );
  }
}
