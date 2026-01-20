import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/fee_calculation_notifier.dart';
import 'package:unitey_agent/screens/home/pay_beneficiary/beneficiary_success_screen.dart';
import 'package:unitey_agent/screens/home/widgets/custom_otp_screen.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import 'package:unitey_agent/widgets/small_card_widget.dart';
import '../../../constant/api_const/app_api.dart';
import '../../../constant/asset_manager.dart';
import '../../../constant/color_manger.dart';
import '../../../constant/constants.dart';
import '../../../constant/font_manager.dart';
import '../../../constant/style_manager.dart';
import '../../../core/notifier/account_details_notifier.dart';
import '../../../core/notifier/beneficiary/pay_remittance_notifier.dart';
import '../../../core/notifier/entity_info_notifier.dart';
import '../../../core/notifier/otp_generate_notifier.dart';
import '../../../generated/l10n.dart';
import '../../../provider/beneficiary_select_notifier.dart';

class BeneficiaryDetailsScreen extends HookWidget {
  const BeneficiaryDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final isLoading = useState<bool>(false) ;
    final selectedBeneficiary =
        Provider.of<BeneficiarySelectNotifier>(context, listen: false);
    final entityInfoNotifier =
        Provider.of<EntityInfoNotifier>(context, listen: false);
    final otpGenerateNotifier =
        Provider.of<OTPGenerateNotifier>(context, listen: false);
    final payRemittance =
        Provider.of<PayRemittanceNotifier>(context, listen: false);
    final cardDetails =
        Provider.of<AccountDetailsNotifier>(context, listen: false)
            .getAccountDetailsModel!
            .result!
            .data;


    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //App Bar Widget
            const BeneficiaryDetailsAppBar(),
            //Body Widget
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: AppPadding.p2.w, top: AppPadding.p6.h),
                    child: Text(
                      "From Account",
                      style: getBoldStyle(
                          color: ColorManager.grey, fontSize: FontSize.s14),
                    ),
                  ),
                  kSizedBox8,
                  SmallCardWidget(
                    cardDetails: cardDetails,
                    height: 80,
                  ),
                  kSizedBox12,
                  //Exchange House details
                  Container(
                    height: 94.h,
                    padding: EdgeInsets.only(
                        top: AppPadding.p8.h,
                        left: AppPadding.p12.w,
                        right: AppPadding.p12.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: ColorManager.grey5,
                        )),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 30.w,
                              width: 30.w,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFFEFEFEF)),
                                  image: DecorationImage(
                                      image: NetworkImage(
                                          "${AppAPI.baseUrl}/files?key=${selectedBeneficiary.getExchangeHouseLogo!}")),
                                  shape: BoxShape.circle),
                            ),
                            kSizedW6,
                            Text(
                              selectedBeneficiary.getExchangeHouseName!,
                              style: getBoldStyle(
                                  color: ColorManager.black,
                                  fontSize: FontSize.s14),
                            ),
                          ],
                        ),
                        kSizedBox5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Transfer Fee",
                                  style: getRegularStyle(
                                      color: ColorManager.grey2),
                                ),
                                kSizedBox5,
                                Container(
                                  height: 22.h,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: AppPadding.p8.w),
                                  decoration: BoxDecoration(
                                      color: Color(0xFFFBF5FC),
                                      border: Border.all(
                                          color: ColorManager.grey4,
                                          width: 0.2),
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SvgPicture.asset(
                                        ImageAssets.sendIc,
                                      ),
                                      kSizedW5,
                                      Text(
                                        "${selectedBeneficiary.getTransferFee} ${selectedBeneficiary.getFromCountry ?? "AED"} ",
                                        style: getSemiBoldStyle(
                                            color: ColorManager.black),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "Time Taken",
                                  style: getRegularStyle(
                                      color: ColorManager.grey2),
                                ),
                                kSizedBox5,
                                Container(
                                  height: 22.h,
                                  width: 66.w,
                                  decoration: BoxDecoration(
                                      color: Color(0xFFFBF5FC),
                                      border: Border.all(
                                          color: ColorManager.grey4,
                                          width: 0.2),
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SvgPicture.asset(
                                        ImageAssets.clockIc,
                                      ),
                                      Text(
                                        "2 days",
                                        style: getSemiBoldStyle(
                                          color: ColorManager.black,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "Conversion Rate",
                                  style: getRegularStyle(
                                      color: ColorManager.grey2),
                                ),
                                kSizedBox5,
                                Container(
                                  height: 22.h,
                                  width: 118.w,
                                  decoration: BoxDecoration(
                                      color: Color(0xFFFBF5FC),
                                      border: Border.all(
                                          color: ColorManager.grey4,
                                          width: 0.2),
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                          "(1 ${selectedBeneficiary.getFromCountry ?? "AED"} = ${selectedBeneficiary.getExchangeRate} ${selectedBeneficiary.getToCountry ?? "INR"})",
                                          style: getSemiBoldStyle(
                                            color: ColorManager.black,
                                          ))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  kSizedBox14,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "To ${selectedBeneficiary.getBeneficiaryNickName}",
                        style: getBoldStyle(
                            color: ColorManager.grey, fontSize: FontSize.s14),
                      ),
                      Text(
                        "See full details",
                        style: getBoldStyle(
                          color: ColorManager.quaternary,
                        ).copyWith(decoration: TextDecoration.underline),
                      )
                    ],
                  ),
                  kSizedBox8,
                  //beneficiary details
                  Container(
                    height: 84.h,
                    padding: EdgeInsets.only(
                        left: AppPadding.p12,
                        top: AppPadding.p12,
                        bottom: AppPadding.p12),
                    decoration: BoxDecoration(
                        color: Color(0xFFFFFBF7),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Color(0xFFFEC390),
                        )),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.transparent,
                          backgroundImage: NetworkImage(
                              "${AppAPI.baseUrl}/files?key=${selectedBeneficiary.getBeneficiaryImage}"),
                        ),
                        kSizedW15,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${selectedBeneficiary.getBeneficiaryName}",
                              style: getBoldStyle(
                                  color: ColorManager.secondaryDark,
                                  fontSize: FontSize.s14),
                            ),
                            RichText(
                                text: TextSpan(
                                    style: getRegularStyle(
                                        color: ColorManager.grey4,
                                        fontSize: FontSize.s14),
                                    children: [
                                  TextSpan(text: "Bank :  "),
                                  TextSpan(
                                      text:
                                          "${selectedBeneficiary.getBeneficiaryBankName}",
                                      style: getRegularStyle(
                                          color: ColorManager.black,
                                          fontSize: FontSize.s14))
                                ])),
                            RichText(
                                text: TextSpan(
                                    style: getRegularStyle(
                                        color: ColorManager.grey4,
                                        fontSize: FontSize.s14),
                                    children: [
                                  TextSpan(text: "Account No :  "),
                                  TextSpan(
                                      text:
                                          "${selectedBeneficiary.getBeneficiaryAccountNumber}",
                                      style: getRegularStyle(
                                          color: ColorManager.black,
                                          fontSize: FontSize.s14))
                                ])),
                          ],
                        )
                      ],
                    ),
                  ),
                  kSizedBox16,

                  isLoading.value ==true?Center(child: CircularIndicatorWidget()):AnimatedSwipeToConfirm(
                    onConfirm: () => confirmTransfer(
                      isLoading: isLoading,
                        entityInfoNotifier: entityInfoNotifier,
                        payRemittance: payRemittance,
                        selectedBeneficiary: selectedBeneficiary,
                        otpGenerateNotifier: otpGenerateNotifier,
                        context: context),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> confirmTransfer(
      {required BeneficiarySelectNotifier selectedBeneficiary,
      required OTPGenerateNotifier otpGenerateNotifier,
        required ValueNotifier  isLoading,
      required EntityInfoNotifier entityInfoNotifier,
      required BuildContext context,
      required PayRemittanceNotifier payRemittance}) async {
    await payRemittance
        .payRemittance(
            totalFee: selectedBeneficiary.getTransferFee.toDouble(),
            exchangeRate: selectedBeneficiary.getExchangeRate.toDouble(),
            creditAmountCurrency: selectedBeneficiary.getToCountry ?? "INR",
            debitCurrency: selectedBeneficiary.getFromCountry ?? "AED",
            creditAmount: selectedBeneficiary.getReceiveAmount.toDouble(),
            serviceId: selectedBeneficiary.getServiceID.toString(),
            feeFxId: selectedBeneficiary.getFeeFxID.toString(),
            notes: "",
            context: context,
            beneficiaryId: selectedBeneficiary.getBeneficiaryId.toString(),
            amount: selectedBeneficiary.getSendAmount.toDouble(),
            // debitCurrency:
            //     entityInfoNotifier.getEntityInfoModel?.result?.homeCurrency ??
            //         "",
            narrative: "",
            purpose: "",
            source: "")
        .then((value) async {
      if (value!.statusCode == 200) {
        isLoading.value = true;
        await otpGenerateNotifier.generateOTP(
            context: context, transactionId: value.result!.referenceNumber);
        final agentProfile = Provider.of<EntityListNotifier>(context,listen: false);
        final feeCalculation = Provider.of<FeeCalculationNotifier>(context, listen: false);
        await feeCalculation.getRemittanceFee(context: context,
            feeFxId: selectedBeneficiary.getFeeFxID!,
            amount: selectedBeneficiary.getSendAmount,
            commissionType:"agent");

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CustomOTPScreen(
                      transactionId: value.result!.referenceNumber,
                      bgImage: ImageAssets.bg,
                      nextScreen:  BeneficiarySuccessScreen(agentName: agentProfile.fullName??"",
                      agentFee: feeCalculation.getAgentFee,),
                    )));

        isLoading.value = false;
      }
      isLoading.value = false;
      // setState(() {
      //   _isLoading = false;
      // });
    });
  }
}

class BeneficiaryDetailsAppBar extends StatelessWidget {
  const BeneficiaryDetailsAppBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedBeneficiary =
        Provider.of<BeneficiarySelectNotifier>(context, listen: false);
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xff2f1733),
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(40),
          bottomLeft: Radius.circular(40),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 108.h,
            left: 234.w,
            child: Opacity(
              opacity: 0.5,
              child: SvgPicture.asset(
                ImageAssets.homeBgFrame,
                height: 147.h,
                // width: 105,
                // height: 147,
                // color: Color.fromRGBO(38, 38, 38, 0.4),
                // color:const Color(0xffFD5BAA),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                //App Bar Widget
                Padding(
                  padding: EdgeInsets.only(left: AppPadding.p6.w),
                  child: Row(
                    children: [
                      IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.adaptive.arrow_back,
                            color: ColorManager.white,
                          )),
                      Text(
                        S.of(context).confirm,
                        style: getSemiBoldStyle(
                            color: ColorManager.white, fontSize: FontSize.s16),
                      )
                    ],
                  ),
                ),
                //Balance Widget
                Padding(
                  padding: EdgeInsets.only(
                      left: AppPadding.p20.w, top: AppPadding.p12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "You are transferring",
                        style: getRegularStyle(
                          color: const Color(0xFFA262A5),
                          fontSize: FontSize.s14,
                        ),
                      ),
                      Text(
                        "${selectedBeneficiary.getSendAmount.toStringAsFixed(2)} ${selectedBeneficiary.getFromCountry ?? "AED"}",
                        style: getBoldStyle(
                            color: ColorManager.secondary,
                            fontSize: FontSize.s20),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: ColorManager.primary,
                  thickness: 1,
                  height: 20.h,
                ),
                Padding(
                  padding: EdgeInsets.only(left: AppPadding.p20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${selectedBeneficiary.getBeneficiaryNickName} receives",
                        style: getRegularStyle(
                            color: const Color(0xFFA262A5),
                            fontSize: FontSize.s14),
                      ),
                      RichText(
                          text: TextSpan(
                              style: getBoldStyle(
                                  color: ColorManager.secondary,
                                  fontSize: FontSize.s20),
                              children: [
                            TextSpan(
                                text:
                                    "${selectedBeneficiary.getReceiveAmount.toStringAsFixed(2)} ${selectedBeneficiary.getToCountry ?? "INR"}"),
                            TextSpan(
                                text: "  within next 2 days",
                                style: getRegularStyle(
                                    color: ColorManager.white,
                                    fontSize: FontSize.s14)),
                          ])),
                    ],
                  ),
                ),
                kSizedBox20,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Animated button
//
class AnimatedSwipeToConfirm extends StatefulWidget {
  const AnimatedSwipeToConfirm({
    Key? key,
    required this.onConfirm,
  }) : super(key: key);
  final VoidCallback onConfirm;

  @override
  _AnimatedSwipeToConfirmState createState() => _AnimatedSwipeToConfirmState();
}

class _AnimatedSwipeToConfirmState extends State<AnimatedSwipeToConfirm> {
  late double _maxWidth;
  double _handleSize = 0;
  double _dragValue = 0;
  double _dragWidth = 0;
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraint) {
      _maxWidth = constraint.maxWidth;
      return AnimatedContainer(
        duration: Duration(milliseconds: 100),
        height: 46.h,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF7B3884),
              Color(0xffC34BD4),
            ],
          ),
          borderRadius: BorderRadius.circular(80),
        ),
        child: Center(
          child: Stack(
            children: [
              Center(
                child: Text(
                  _dragWidth > 150 ? " " : "Swipe to send money",
                  // _confirmed ? " " : "Swipe to send money",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                      ),
                ),
              ),
              AnimatedContainer(
                duration: Duration(milliseconds: 100),
                width: _dragWidth <= _handleSize ? 44.w : _dragWidth,
                child: Row(
                  children: [
                    const Expanded(child: SizedBox.shrink()),
                    GestureDetector(
                        onVerticalDragUpdate: _onDragUpdate,
                        onVerticalDragEnd: _onDragEnd,
                        child: Container(
                            height: 44.h,
                            width: 41.w,
                            margin: EdgeInsets.symmetric(vertical: 4),
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Color.fromRGBO(255, 255, 255, 0.5),
                                    Color.fromRGBO(255, 255, 255, 0),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )),
                            child: SvgPicture.asset(ImageAssets.swipeArrow))),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragValue = (details.globalPosition.dx) / _maxWidth;
      _dragWidth = _maxWidth * _dragValue;
    });
    print(_dragWidth);
  }

  void _onDragEnd(DragEndDetails details) {
    if (_dragValue > .9) {
      _dragValue = 1;
    } else {
      _dragValue = 0;
    }

    setState(() {
      _dragWidth = _maxWidth * _dragValue;
      _confirmed = _dragValue == 1;
    });

    if (_dragValue == 1) {
      widget.onConfirm();
      setState(() {
        _dragWidth = 0;
      });
    }
  }
}
