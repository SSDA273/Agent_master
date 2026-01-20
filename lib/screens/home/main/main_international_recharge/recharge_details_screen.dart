import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/provider/international_bill_selector.dart';
import 'package:unitey_agent/screens/home/widgets/custom_otp_screen.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

import '../../../../constant/asset_manager.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/constants.dart';
import '../../../../constant/font_manager.dart';
import '../../../../constant/style_manager.dart';
import '../../../../constant/values_manger.dart';
import '../../../../core/notifier/account_details_notifier.dart';
import '../../../../core/notifier/bill/bill_list_notifier.dart';
import '../../../../core/notifier/bill/bill_service_fee_notifier.dart';
import '../../../../core/notifier/billers/pay_bill_notifier.dart';
import '../../../../core/notifier/entity_info_notifier.dart';
import '../../../../core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import '../../../../core/notifier/otp_generate_notifier.dart';
import '../../../../provider/biller_select_notifier.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/small_card_widget.dart';
import '../../pay_bills/pay_bills_success_screen.dart';

class RechargeDetailsScreen extends HookWidget {
  const RechargeDetailsScreen({Key? key, this.type}) : super(key: key);
  final String? type;

  @override
  Widget build(BuildContext context) {
    final isLoading = useState<bool>(false);
    final cardDetails =
        Provider.of<AccountDetailsNotifier>(context, listen: false)
            .getAccountDetailsModel!
            .result!
            .data;
    final selectedBill =
        Provider.of<InternationalBillSelector>(context, listen: false);
    final selectBillNotifier =
        Provider.of<BillsSelectionNotifier>(context, listen: false);
    final billServiceFee =
        Provider.of<BillServiceFeeNotifier>(context, listen: false);
    final payBill = Provider.of<PayBillNotifier>(context, listen: false);
    final entityInfoNotifier =
        Provider.of<EntityInfoNotifier>(context, listen: false);
    final otpGenerateNotifier =
        Provider.of<OTPGenerateNotifier>(context, listen: false);
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //AppBar
                  const AppBar(),
                  kSizedBox10,
                  //Number and Card Details
                  NumberWidget(selectedBill: selectedBill),
                  kSizedBox10,
                  //Card
                  SmallCardWidget(
                    cardDetails: cardDetails,
                    height: 92,
                    cardChangeTap: () {},
                  ),
                  kSizedBox15,
                  //Details
                  Container(
                    width: double.infinity,
                    color: ColorManager.white,
                    // margin: EdgeInsets.only(top: AppMargin.m8),
                    padding: EdgeInsets.symmetric(horizontal: AppPadding.p16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Review Plan Details",
                          style: getSemiBoldStyle(
                              color: ColorManager.primary,
                              fontSize: FontSize.s16),
                        ),
                        kSizedBox8,
                        Container(
                          height: 95.h,
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                              horizontal: AppPadding.p10,
                              vertical: AppPadding.p6),
                          decoration: BoxDecoration(
                              color: ColorManager.secondary.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(8)),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                        text: TextSpan(
                                            style: getRegularStyle(
                                                color: ColorManager.grey,
                                                fontSize: FontSize.s14),
                                            text: "validity: ",
                                            children: [
                                          TextSpan(
                                              text:
                                                  "${selectedBill.getSelectedPlan.planValidity} Days",
                                              style: getSemiBoldStyle(
                                                  color: ColorManager.black,
                                                  fontSize: FontSize.s14))
                                        ])),
                                    kSizedBox2,
                                    RichText(
                                        text: TextSpan(
                                            style: getRegularStyle(
                                                color: ColorManager.grey,
                                                fontSize: FontSize.s14),
                                            text: "talktime: ",
                                            children: [
                                          TextSpan(
                                              text: selectedBill
                                                  .getSelectedPlan.talkTime,
                                              style: getSemiBoldStyle(
                                                  color: ColorManager.primary,
                                                  fontSize: FontSize.s14))
                                        ])),
                                    // Text("talktime: ${f.talkTime}"),
                                    kSizedBox2,
                                    Text(
                                      selectedBill
                                          .getSelectedPlan.planDescription,
                                      // overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.justify,
                                      style: getRegularStyle(
                                          color: ColorManager.grey3,
                                          fontSize: FontSize.s12),
                                    ),
                                  ],
                                ),
                                // kSizedBox5,
                                // Text(f.planName,
                                //   textAlign: TextAlign.start,),
                                kSizedBox10,
                              ],
                            ),
                          ),
                        ),
                        kSizedBox15,
                        Text(
                          "Prepaid Recharge Details",
                          style: getSemiBoldStyle(
                              color: ColorManager.primary,
                              fontSize: FontSize.s16),
                        ),
                        kSizedBox10,
                        Row(
                          children: [
                            Text(
                              "Recharge Amount",
                              style: getRegularStyle(
                                  color: ColorManager.grey3,
                                  fontSize: FontSize.s14),
                            ),
                            kSizedW5,
                            Text(
                              "(inclusive of VAT):",
                              style: getBoldStyle(
                                  color: ColorManager.grey1,
                                  fontSize: FontSize.s14),
                            ),
                            const Spacer(),
                            Text(
                              "${selectedBill.getAmount}.00 ${billServiceFee.getBillServiceFee!.result!.rechargeCurrency!}",
                              style: getBoldStyle(
                                  color: ColorManager.black3,
                                  fontSize: FontSize.s16),
                            )
                          ],
                        ),
                        billServiceFee.getBillServiceFee!.result!.totalFee != 0
                            ? kSizedBox10
                            : kSizedBox,
                        billServiceFee.getBillServiceFee!.result!.totalFee != 0
                            ? Row(
                                children: [
                                  Text(
                                    "AED Amount:",
                                    style: getRegularStyle(
                                        color: ColorManager.grey3,
                                        fontSize: FontSize.s14),
                                  ),
                                  const Spacer(),
                                  Text(
                                    "${amountFormatter.format(billServiceFee.getBillServiceFee?.result?.amount ?? 0)} AED",
                                    style: getBoldStyle(
                                        color: ColorManager.secondaryDark,
                                        fontSize: FontSize.s16),
                                  ),
                                ],
                              )
                            : kSizedBox,
                        billServiceFee.getBillServiceFee!.result!.totalFee != 0
                            ? kSizedBox10
                            : kSizedBox,
                        billServiceFee.getBillServiceFee!.result!.totalFee != 0
                            ? Row(
                                children: [
                                  Text(
                                    "Fee:",
                                    style: getRegularStyle(
                                        color: ColorManager.grey3,
                                        fontSize: FontSize.s14),
                                  ),
                                  const Spacer(),
                                  Text(
                                    "${amountFormatter.format(billServiceFee.getBillServiceFee?.result?.totalFee ?? 0)} AED",
                                    style: getBoldStyle(
                                        color: ColorManager.black3,
                                        fontSize: FontSize.s16),
                                  ),
                                ],
                              )
                            : kSizedBox,
                        kSizedBox10,
                        Row(
                          children: [
                            Text(
                              "Payable AED Amount:",
                              style: getBoldStyle(
                                color: ColorManager.black,
                                fontSize: FontSize.s18,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              "${amountFormatter.format(billServiceFee.getBillServiceFee?.result?.totalAmount ?? 0)} AED",
                              style: getBoldStyle(
                                  color: ColorManager.tertiary,
                                  fontSize: FontSize.s20),
                            ),
                          ],
                        ),
                        kSizedBox35,
                        Center(
                            child: isLoading.value
                                ? const CircularIndicatorWidget()
                                : CustomButton(
                                    onTap: () async {
                                      isLoading.value = true;
                                      await payBill
                                          .payBill(
                                              rechargeAmount: double.parse(
                                                  selectedBill.getAmount),
                                              mobileNumber:
                                                  selectedBill.getMobileNumber,
                                              currency: billServiceFee
                                                  .getBillServiceFee!
                                                  .result!
                                                  .rechargeCurrency!,
                                              isInternational: true,
                                              feeStructure: billServiceFee
                                                  .getBillServiceFee!
                                                  .result!
                                                  .feeStructure,
                                              debitAmountCurrency:
                                                  entityInfoNotifier
                                                          .getEntityInfoModel
                                                          ?.result
                                                          ?.homeCurrency ??
                                                      "",
                                              serviceId: selectBillNotifier
                                                  .getBillServiceId!,
                                              billerId:
                                                  selectBillNotifier.getBillId,
                                              context: context,
                                              billAmount:  billServiceFee.getBillServiceFee?.result?.amount??0,
                                              billNotes: "")
                                          .then((value) async {
                                        if (value!.statusCode == 200) {
                                          isLoading.value = false;
                                          final agentProfile =
                                              Provider.of<EntityListNotifier>(
                                                  context,
                                                  listen: false);
                                          await otpGenerateNotifier.generateOTP(
                                              context: context,
                                              transactionId: value
                                                  .result!.referenceNumber);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    CustomOTPScreen(
                                                      transactionId: value
                                                          .result!
                                                          .referenceNumber,
                                                      bgImage:
                                                          ImageAssets.billsBg,
                                                      nextScreen:
                                                          PayBillsSuccessScreen(
                                                        agentName: agentProfile
                                                                .fullName ??
                                                            "",
                                                        agentFee: billServiceFee
                                                                .getBillServiceFee!
                                                                .result!
                                                                .agentFee
                                                                ?.toStringAsFixed(
                                                                    2) ??
                                                            "0.00",
                                                        isInternational: true,
                                                      ),
                                                    )),
                                          );
                                        }
                                      });
                                      isLoading.value = false;
                                      // Navigator.push(
                                      //     context,
                                      //     MaterialPageRoute(
                                      //         builder: (context) => CustomOTPScreen(
                                      //             transactionId: "345",
                                      //             bgImage: ImageAssets.billsBg,
                                      //             nextScreen: PayBillsSuccessScreen(
                                      //               agentName:
                                      //                   agentProfile.fullName ?? "",
                                      //               agentFee: "0.00",
                                      //               isInternational: true,
                                      //             ))));
                                    },
                                    width: 169,
                                    text: "Recharge Now")),
                        kSizedBox20,
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
                bottom: 0, right: 0, child: Image.asset(ImageAssets.billsBg)),
          ],
        ),
      ),
    );
  }
}

class AppBar extends StatelessWidget {
  const AppBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).padding.top + 55.h,
      width: double.infinity,
      padding: EdgeInsets.only(top: AppPadding.p13.h),
      decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(12),
              bottomLeft: Radius.circular(12))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back,
              color: ColorManager.white,
            ),
          ),
          RichText(
              text: TextSpan(children: [
            TextSpan(
              text: "Mobile Recharge International",
              style: getSemiBoldStyle(
                  color: ColorManager.white, fontSize: FontSize.s16),
            ),
            TextSpan(
                text: "\nDetails of the transactions",
                style: getRegularStyle(color: ColorManager.grey4))
          ])),
        ],
      ),
    );
  }
}

class NumberWidget extends StatelessWidget {
  const NumberWidget({
    Key? key,
    required this.selectedBill,
  }) : super(key: key);

  final InternationalBillSelector selectedBill;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p16, vertical: AppPadding.p14),
      decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      child: Padding(
        padding: const EdgeInsets.only(left: AppPadding.p8),
        child: Row(
          children: [
            Container(
              height: 50.w,
              width: 50.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ColorManager.grey4),
                image: DecorationImage(
                    image: NetworkImage(
                        "${AppAPI.baseUrl}/files?key=${selectedBill.getSelectedOperator.logo}"),
                    // image: NetworkImage( "${AppAPI.baseUrl}/files?key=${type=="newBills"?selectedBillerNotifier.getBillLogo!:selectedBillerNotifier.getBillerLogo!}"),
                    fit: BoxFit.cover),
              ),
            ),
            kSizedW15,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${selectedBill.getPrefixCode} ${selectedBill.getMobileNumber}",
                  style: getBoldStyle(
                      color: ColorManager.primary, fontSize: FontSize.s22),
                ),
                RichText(
                    text: TextSpan(
                        style: getRegularStyle(
                            color: ColorManager.black, fontSize: FontSize.s16),
                        children: [
                      TextSpan(text: selectedBill.getSelectedOperator.name),
                      TextSpan(
                          text: "  ${selectedBill.getSelectedCircle.name}",
                          style: getRegularStyle(color: ColorManager.grey2)),
                    ])),
              ],
            )
          ],
        ),
      ),
    );
  }
}
