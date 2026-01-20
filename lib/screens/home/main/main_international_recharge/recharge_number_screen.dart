import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/bill/international/international_circle_notifier.dart';
import 'package:unitey_agent/models/international_plan_model/plan_result_model.dart';
import 'package:unitey_agent/screens/home/main/main_international_recharge/recharge_details_screen.dart';
import 'package:unitey_agent/screens/home/main/main_international_recharge/recharge_plan_screen.dart';

import '../../../../constant/api_const/app_api.dart';
import '../../../../constant/asset_manager.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/constants.dart';
import '../../../../constant/font_manager.dart';
import '../../../../constant/style_manager.dart';
import '../../../../constant/values_manger.dart';
import '../../../../core/notifier/bill/bill_list_notifier.dart';
import '../../../../core/notifier/bill/bill_service_fee_notifier.dart';
import '../../../../core/notifier/bill/international/intenational_plan_notifier.dart';
import '../../../../core/notifier/bill/international/international_operator_notifier.dart';
import '../../../../core/notifier/remittance/currency_list_notifier.dart';
import '../../../../generated/l10n.dart';
import '../../../../provider/biller_select_notifier.dart';
import '../../../../provider/international_bill_selector.dart';
import '../../../../widgets/circular_indicator_widget.dart';
import '../../../../widgets/custom_button.dart';

class RechargeNumberScreen extends HookWidget {
  const RechargeNumberScreen({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  Widget build(BuildContext context) {
    final planNotifier = Provider.of<InternationalPlanNotifier>(context);

    final mobileNumber = useTextEditingController();
    final amount = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final isLoading = useState<bool>(false);

    List<DropdownMenuItem<String>> dropDownItems = [
      DropdownMenuItem(
        value: "choose operator",
        child: Text("Choose Operator",
            style: getRegularStyle(color: ColorManager.grey3)),
      ),
    ];
    List<DropdownMenuItem<String>> circleItems = [
      DropdownMenuItem(
        value: "choose circle",
        child: Text("Choose Circle",
            style: getRegularStyle(color: ColorManager.grey3)),
      ),
    ];

    //HookWidget InitState
    useEffect(
      () {
        final internationalNotifier =
            Provider.of<InternationalOperatorNotifier>(context, listen: false)
                .getOperatorList;
        if (internationalNotifier!.result!.isNotEmpty) {
          for (var data in internationalNotifier.result![0].products!) {
            dropDownItems.add(DropdownMenuItem(
              value: data.serviceId,
              child: Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: NetworkImage(
                              "${AppAPI.baseUrl}/files?key=${data.logo}"),
                          fit: BoxFit.cover,
                        )),
                  ),
                  kSizedW10,
                  Text(data.name!),
                ],
              ),
            ));
          }
        }

        final circleNotifier =
            Provider.of<InternationalCircleNotifier>(context, listen: false)
                .getCircleModel;
        if (circleNotifier!.result!.isNotEmpty) {
          for (var data in circleNotifier.result!) {
            circleItems.add(DropdownMenuItem(
              value: data.code,
              child: Text(data.name),
            ));
          }
        }
      },
    );

    final selectedOperatorValue = useState<String>("choose operator");
    final selectedCircleValue = useState<String>('choose circle');
    final internationalNotifier =
        Provider.of<InternationalOperatorNotifier>(context, listen: false)
            .getOperatorList;
    final circleNotifier =
        Provider.of<InternationalCircleNotifier>(context, listen: false)
            .getCircleModel;
    final selectInternationalBill =
        Provider.of<InternationalBillSelector>(context, listen: false);
    final selectBill =
        Provider.of<BillsSelectionNotifier>(context, listen: false);
    final isValid = useState<bool>(false);
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //AppBar
                    AppBar(title: title),
                    //Body
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p12, vertical: AppPadding.p15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              kSizedBox12,
                              Text(
                                "Select your operator",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                              ),
                              kSizedBox5,
                              DropdownButtonFormField(
                                menuMaxHeight: 300,

                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: ColorManager.grey5, width: 2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: ColorManager.grey5, width: 2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                style: getBoldStyle(
                                    color: ColorManager.black3,
                                    fontSize: FontSize.s14),
                                validator: (value) =>
                                    value == null ? "Select a operator" : null,
                                // dropdownColor: ColorManager.white,

                                value: selectedOperatorValue.value,
                                onChanged: (value) {
                                  print("selecetd operatore ${value}");
                                  selectedOperatorValue.value = value as String;
                                  internationalNotifier!.result![0].products!
                                      .map((e) {
                                    if (e.serviceId.toString() == value) {
                                      selectInternationalBill.selectOperator(e);
                                      selectBill.selectedBillProduct(e);
                                      if (selectedCircleValue.value !=
                                          "choose circle") {
                                        planNotifier.getPlan(
                                            context: context,
                                            productId: e.id!,
                                            serviceId: e.serviceId!,
                                            circleId:
                                                selectedCircleValue.value);
                                        amount.clear();
                                      }
                                    }
                                  }).toList();
                                },
                                items: dropDownItems,
                              ),
                              kSizedBox15,
                              Text(
                                "Enter phone Number",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                              ),
                              kSizedBox5,
                              TextFormField(
                                controller: mobileNumber,
                                keyboardType: TextInputType.number,
                                style: getSemiBoldStyle(
                                    color: ColorManager.black3,
                                    fontSize: FontSize.s16),
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                  prefix: Text("${selectInternationalBill.getPrefixCode} ",
                                      style: getSemiBoldStyle(
                                          color: ColorManager.black3,
                                          fontSize: FontSize.s16)),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(10),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onEditingComplete: () {
                                  if (mobileNumber.text.length == 10) {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return S.of(context).pleaseEnterTheValue;
                                  }
                                  return null;
                                },
                              ),
                              kSizedBox15,
                              Text(
                                "Select your circle",
                                style: getRegularStyle(
                                    color: ColorManager.grey3,
                                    fontSize: FontSize.s14),
                              ),
                              kSizedBox5,
                              DropdownButtonFormField(
                                  menuMaxHeight: 300,
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorManager.grey5, width: 2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorManager.grey5, width: 2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  style: getBoldStyle(
                                      color: ColorManager.black3,
                                      fontSize: FontSize.s14),
                                  validator: (value) =>
                                      value == null ? "Select a circle" : null,
                                  // dropdownColor: ColorManager.white,
                                  value: selectedCircleValue.value,
                                  onChanged: selectedOperatorValue.value ==
                                          "choose operator"
                                      ? null
                                      : (value) {
                                          selectedCircleValue.value =
                                              value as String;
                                          internationalNotifier!
                                              .result![0].products!
                                              .map((e) {
                                            if (e.serviceId ==
                                                selectedOperatorValue.value) {
                                              planNotifier.getPlan(
                                                  context: context,
                                                  productId: e.id!,
                                                  serviceId: e.serviceId!,
                                                  circleId: value);
                                            }
                                          }).toList();

                                          circleNotifier!.result!.map((e) {
                                            if (e.code == value) {
                                              selectInternationalBill
                                                  .selectCircle(e);
                                            }
                                          }).toList();
                                        },
                                  items: circleItems),
                              kSizedBox15,
                              Text(
                                "Amount",
                                style: getRegularStyle(
                                    color: ColorManager.grey,
                                    fontSize: FontSize.s14),
                              ),
                              kSizedBox5,
                              TextFormField(
                                controller: amount,
                                keyboardType: TextInputType.number,
                                style: getSemiBoldStyle(
                                    color: ColorManager.black3,
                                    fontSize: FontSize.s16),
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                  prefix: const Text(
                                    "₹ ",
                                  ),
                                  prefixStyle: getSemiBoldStyle(
                                      color: ColorManager.black3,
                                      fontSize: FontSize.s18),
                                  suffixIcon: planNotifier.getIsLoading
                                      ? const CupertinoActivityIndicator()
                                      : TextButton(
                                          onPressed: selectedCircleValue
                                                      .value ==
                                                  "choose circle"
                                              ? null
                                              : () async {
                                                  final selectedAmount =
                                                      await Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  RechargePlanScreen()));
                                                  amount.text =
                                                      selectedAmount ?? "";
                                                },
                                          child: Text("View Plan",
                                              style: getSemiBoldStyle(
                                                color: ColorManager.black3,
                                              )),
                                        ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(5),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onEditingComplete: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return S.of(context).pleaseEnterTheValue;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),

                          kSizedBox40,
                          //Button Widget
                          Center(
                            child: isLoading.value
                                ? const CircularIndicatorWidget()
                                : CustomButton(
                                    onTap: () async {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      if (mobileNumber.text.isNotEmpty &&
                                          amount.text.isNotEmpty &&
                                          selectedCircleValue.value !=
                                              "choose circle" &&
                                          selectedOperatorValue.value !=
                                              "choose operator") {
                                        //To check the entered amount is available on plan
                                        for (var planData in planNotifier
                                            .getPlanModel!.result!) {
                                          if (planData.amount == amount.text) {
                                            isValid.value = true;
                                            selectInternationalBill
                                                .selectPlan(planData);
                                          }
                                        }

                                        if (isValid.value) {
                                          isLoading.value = true;
                                          selectInternationalBill
                                              .enteredRechargeData(
                                                  number: mobileNumber.text,
                                                  amount: amount.text);

                                          context
                                              .read<BillServiceFeeNotifier>()
                                              .getBillFee(
                                                  context: context,
                                                  serviceId: selectBill
                                                      .getBillServiceId!,
                                                  amount:
                                                      double.parse(amount.text),
                                                  isInternational: true,
                                                  currency:
                                                      selectInternationalBill
                                                          .getCurrency)
                                              .then((value) {
                                            if (value == "ok") {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const RechargeDetailsScreen()));
                                              isValid.value = false;
                                              isLoading.value = false;
                                            } else {
                                              isLoading.value = false;
                                            }
                                          });
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text(
                                                "Please select a valid plan amount"),
                                            backgroundColor: ColorManager.red,
                                          ));
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content: Text("Field Required"),
                                          backgroundColor: ColorManager.red,
                                        ));
                                      }
                                    },
                                    width: 169,
                                    text: "Continue"),
                          ),
                          kSizedBox30,
                        ],
                      ),
                    ),
                  ],
                ),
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
    required this.title,
  }) : super(key: key);

  final String title;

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
          Text(
            "Mobile Recharge $title",
            style: getSemiBoldStyle(
                color: ColorManager.white, fontSize: FontSize.s16),
          )
        ],
      ),
    );
  }
}
