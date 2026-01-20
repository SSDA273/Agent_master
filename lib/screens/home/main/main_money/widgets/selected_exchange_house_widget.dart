import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/core/notifier/remittance/fee_calculation_notifier.dart';

import '../../../../../constant/api_const/app_api.dart';
import '../../../../../constant/values_manger.dart';
import '../../../../../core/notifier/remittance/exchange_house_list_provider.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../provider/beneficiary_select_notifier.dart';
import '../../../../../widgets/circular_indicator_widget.dart';

class SelectedExchangeHouseWidget extends StatelessWidget {
  const SelectedExchangeHouseWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedBeneficiary =
        Provider.of<BeneficiarySelectNotifier>(context, listen: true);
    return Consumer<ExchangeHouseListNotifier>(
        builder: (context, snapshot, child) {
      return snapshot.isLoading == true
          ? const CircularIndicatorWidget()
          : snapshot.getIsResultIsEmpty == true
              ? Center(
                  child: Text(
                    "Exchange house not available for ${selectedBeneficiary.getFromCountry??"AED"} to ${selectedBeneficiary.getToCountry ??"INR"}",
                    style: getSemiBoldStyle(
                        color: ColorManager.grey, fontSize: FontSize.s14),
                  ),
                )
              : DottedBorder(
                  color: ColorManager.quaternary,
                  strokeWidth: 2,
                  dashPattern: const [10, 10],
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(15),
                  child: Container(
                    padding:  EdgeInsets.fromLTRB(AppPadding.p13.w,
                        AppPadding.p10.w, AppPadding.p12.w, AppPadding.p10.w),
                    width: double.infinity,
                    height: 106.h,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).conversionRate,
                              style: getRegularStyle(color: ColorManager.grey),
                            ),
                            Text(S.of(context).transferFee,
                                style:
                                    getRegularStyle(color: ColorManager.grey)),
                          ],
                        ),
                        kSizedBox2,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                "1 ${snapshot.getExchangeHouseModel!.result![0].products![0].fee!.fromCurrency} = ${snapshot.getExchangeHouseModel!.result![0].products![0].fee!.fxRate} ${snapshot.getExchangeHouseModel!.result![0].products![0].fee!.toCurrency}",
                                style: getBoldStyle(
                                    color: ColorManager.primary,
                                    fontSize: FontSize.s14),
                            ),
                            Text(
                                  "${selectedBeneficiary.getTransferFee} ${selectedBeneficiary.getFromCountry??"AED"}",
                                  // "${selectedBeneficiary.getTransferFee.toStringAsFixed(2)} ${selectedBeneficiary.getFromCountry??"AED"}",
                                  style: getBoldStyle(
                                      color: ColorManager.black,
                                      fontSize: FontSize.s14),
                                ),

                          ],
                        ),
                        kSizedBox2,
                        Divider(
                          color: ColorManager.quaternary,
                          height: 3,
                        ),
                        kSizedBox2,
                        Flexible(
                          child: Row(
                            children: [
                              Container(
                                height: 30.w,
                                width: 30.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: Color(0xFFEFEFEF)),
                                    image: DecorationImage(
                                image:NetworkImage("${AppAPI.baseUrl}/files?key=${snapshot.getExchangeHouseModel!.result![0].products![0].logo}"),
                              fit: BoxFit.cover
                          )
                                ),
                              ),
                              kSizedW10,
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    snapshot.getExchangeHouseModel!.result![0]
                                        .products![0].name
                                        .toString(),
                                    style: getRegularStyle(
                                        color: ColorManager.grey),
                                  ),
                                  Text(
                                    "★ 4.5 🕒 2 days",
                                    style: getRegularStyle(
                                        color: ColorManager.secondaryDark),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              OutlinedButton(
                                  style: ButtonStyle(
                                      shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(18.0),
                                              side: BorderSide(
                                                  color: ColorManager.black)))),
                                  onPressed: () {},
                                  child: Text(S.of(context).change,
                                      style: getRegularStyle(
                                          color: ColorManager.grey)))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
    });
  }
}
