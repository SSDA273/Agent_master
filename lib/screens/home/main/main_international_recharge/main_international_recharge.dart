import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/bill/bill_list_notifier.dart';
import 'package:unitey_agent/screens/home/main/main_international_recharge/recharge_number_screen.dart';

import '../../../../constant/api_const/app_api.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/constants.dart';
import '../../../../constant/font_manager.dart';
import '../../../../constant/style_manager.dart';
import '../../../../constant/values_manger.dart';
import '../../../../core/notifier/bill/international/international_country_notifier.dart';
import '../../../../extension/color_extension.dart';
import '../../../../widgets/circular_indicator_widget.dart';
import 'country_select_screen.dart';

class MainIndianRechargeWidget extends StatelessWidget {
  const MainIndianRechargeWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: AppPadding.p16),
          child: Row(
            children: [
              Text(
                "International Recharge",
                style: getBoldStyle(
                    color: ColorManager.black, fontSize: FontSize.s20),
              ),
              //Todo:Add Indian flag
              // Image.network("")
            ],
          ),
        ),
        kSizedBox5,
        Padding(
          padding: const EdgeInsets.only(left: AppPadding.p16),
          child: Text("Use your wallet points to shop more",
              style: Theme.of(context).textTheme.bodyLarge),
        ),
        kSizedBox14,
        SizedBox(
          height: 120.h,
          child: Consumer<BillListNotifier>(builder: (context, billList, _) {
            return billList.isLoading == true
                ? const CircularIndicatorWidget()
                : ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(left: AppPadding.p16.w),
                    itemCount: billList.getInternationalLength,
                    itemBuilder: (context, index) {
                      final bills =
                          billList.getInternationalBillModel!.result![index];
                      return InkWell(
                          onTap: () async{
                            showDialog(
                                context: context, builder: (context){
                              return CircularIndicatorWidget();
                            });
                           await context.read<InternationalCountryNotifier>().getCountry(
                                context: context,
                                subCategoryId: bills.id!);
                           Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const CountrySelectScreen()));
                          },
                          child: Container(
                            width: 122.w,
                            height: 114.h,
                            margin: EdgeInsets.only(right: AppPadding.p16),
                            decoration: BoxDecoration(
                                color: HexColor.fromHex(
                                    bills.branding?.secondary ?? "#FBF2FD"),
                                borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 40.w,
                                  width: 40.w,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: AppPadding.p9,
                                      horizontal: AppPadding.p10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: ColorManager.white),
                                  child: Image.network(
                                      "${AppAPI.baseUrl}/files?key=${bills.logo}"),
                                ),
                                kSizedBox5,
                                SizedBox(
                                  width: 76.w,
                                  child: Text(
                                    bills.name ?? "",
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    style: getBoldStyle(
                                        color: HexColor.fromHex(
                                            bills.branding?.primary ??
                                                "#7B3884"),
                                        fontSize: FontSize.s14),
                                  ),
                                )
                              ],
                            ),
                          ));
                    },
                  );
          }),
        ),
        kSizedBox14,

      ],
    );
  }
}
