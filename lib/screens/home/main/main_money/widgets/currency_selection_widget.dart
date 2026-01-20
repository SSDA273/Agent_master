import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/remittance/fee_calculation_notifier.dart';
import 'package:unitey_agent/screens/home/main/main_money/widgets/money_text_widget.dart';
import 'package:unitey_agent/screens/widgets/text_widget.dart';
import '../../../../../constant/asset_manager.dart';
import '../../../../../constant/color_manger.dart';
import '../../../../../constant/constants.dart';
import '../../../../../constant/style_manager.dart';
import '../../../../../constant/values_manger.dart';
import '../../../../../core/notifier/remittance/currency_list_notifier.dart';
import '../../../../../core/notifier/remittance/exchange_house_list_provider.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../provider/beneficiary_select_notifier.dart';
import '../../../../../widgets/circular_indicator_widget.dart';

class CurrencySelectionWidget extends HookWidget {
  const CurrencySelectionWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sendMoneyController = useTextEditingController();
    final receiveMoneyController = useTextEditingController();
    final selectedBeneficiary = Provider.of<BeneficiarySelectNotifier>(context, listen: false);
    final getExchangesNotifier = Provider.of<ExchangeHouseListNotifier>(context, listen: false);
    final feeCalculation = Provider.of<FeeCalculationNotifier>(context, listen: false);
    final fromCode = useValueNotifier("");
    final fromImage = useValueNotifier("");
    final toCode = useValueNotifier("");
    final toImage = useValueNotifier("");
    return HookBuilder(builder: (context) {
      var fromCurrencyCode = useValueListenable(fromCode);
      var fromCurrencyImage = useValueListenable(fromImage);
      var toCurrencyCode = useValueListenable(toCode);
      var toCurrencyImage = useValueListenable(toImage);
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).from,
                      style: getRegularStyle(
                        color: ColorManager.black,
                      ),
                    ),
                    kSizedBox5,
                    Consumer<CurrencyListNotifier>(
                        builder: (context, snapshot, child) {
                      return snapshot.isLoading == true
                          ? const CircularIndicatorWidget()
                          : DropdownButtonFormField<String>(
                              menuMaxHeight: 200,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: ColorManager.grey5, width: 1)),
                                contentPadding:
                                    const EdgeInsets.fromLTRB(0, 0, 10, 0),
                                prefixIconConstraints:
                                    const BoxConstraints(minWidth: 50),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(4.0)),
                                  borderSide:
                                      BorderSide(color: ColorManager.grey5),
                                ),
                                floatingLabelStyle: getSemiBoldStyle(
                                    color: ColorManager.primary),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(4.0)),
                                  borderSide:
                                      BorderSide(color: ColorManager.grey5),
                                ),
                                prefixIcon: Transform.scale(
                                  scale: 1.5,
                                  child: Image.network(fromImage.value.isEmpty
                                      ? snapshot.getCurrencyModel!.result![2]
                                          .countryFlag
                                          .toString()
                                      : fromCurrencyImage,
                                  ),
                                ),
                              ),
                              // hint: Text(
                              //   fromCode.value.isEmpty
                              //       ? "AED"
                              //       : fromCurrencyCode,
                              //   style: Theme.of(context).textTheme.bodyMedium,
                              // ),
                              value: fromCode.value.isEmpty
                                  ? "AED"
                                  : fromCurrencyCode,
                              icon: const Icon(Icons.keyboard_arrow_down),
                              items: snapshot.getCurrencyModel!.result!
                                  .map((item) {
                                return DropdownMenuItem<String>(
                                  value: item.currencyCode,
                                  onTap: () {
                                    fromImage.value = item.countryFlag!;
                                    fromCode.value = item.currencyCode!;
                                    sendMoneyController.clear();
                                    receiveMoneyController.clear();

                                    //Notifying Which Country is selected
                                    selectedBeneficiary.selectCountry(
                                      toCode.value.isEmpty
                                          ? "INR"
                                          : toCode.value,
                                      item.currencyCode.toString(),
                                    );

                                    //Calling API to get Fee Structure of selected Country
                                    getExchangesNotifier.getExchangeHouseList(
                                        context: context,
                                        fromCurrency:
                                            item.currencyCode.toString(),
                                        //Todo: change
                                        toCurrency: toCode.value.isEmpty
                                            ? "INR"
                                            : toCode.value);
                                  },
                                  child: Text(
                                    item.currencyCode.toString(),
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                );
                              }).toList(),
                              onChanged: (_) {},
                            );
                    }),
                  ],
                ),
              ),
              kSizedW10,
              //Todo: Currently Currency swap is disabled. Uncomment when client says to add that features.
              Column(
                children: [
                  kSizedBox15,
                  // GestureDetector(
                  //   onTap: () {
                  //     sendMoneyController.clear();
                  //     receiveMoneyController.clear();
                  //     var temp =
                  //         fromCode.value.isEmpty ? "AED" : fromCode.value;
                  //     var tempImage = fromImage.value.isEmpty
                  //         ? "https://flagcdn.com/16x12/ae.png"
                  //         : fromImage.value;
                  //     fromCode.value =
                  //         toCode.value.isEmpty ? "INR" : toCode.value;
                  //     fromImage.value = toImage.value.isEmpty
                  //         ? "https://flagcdn.com/16x12/in.png"
                  //         : toImage.value;
                  //     toCode.value = temp;
                  //     toImage.value = tempImage;
                  //     print("temp is $temp");
                  //     print("Now From is ${fromCode.value}");
                  //     print("Now To is ${toCode.value}");
                  //
                  //     getExchangesNotifier.getExchangeHouseList(
                  //         context: context,
                  //         fromCurrency: fromCode.value,
                  //         toCurrency: toCode.value);
                  //     selectedBeneficiary.selectCountry(
                  //         toCode.value, fromCode.value);
                  //   },
                  //   child:
                  SvgPicture.asset(
                    ImageAssets.changeIcon,
                    height: 24,
                    width: 24,
                  ),
                  // ),
                ],
              ),
              kSizedW10,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).to,
                      style: getRegularStyle(
                        color: ColorManager.black,
                      ),
                    ),
                    kSizedBox5,
                    Consumer<CurrencyListNotifier>(
                        builder: (context, snapshot, child) {
                      return snapshot.isLoading == true
                          ? const CircularIndicatorWidget()
                          : DropdownButtonFormField<String>(
                              menuMaxHeight: 200,
                              icon: const Icon(Icons.keyboard_arrow_down),
                              decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: ColorManager.grey5, width: 1)),
                                  contentPadding:
                                      const EdgeInsets.fromLTRB(0, 0, 10, 0),
                                  prefixIconConstraints:
                                      const BoxConstraints(minWidth: 50),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(4.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                  floatingLabelStyle: getSemiBoldStyle(
                                      color: ColorManager.primary),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(4.0)),
                                    borderSide:
                                        BorderSide(color: ColorManager.grey5),
                                  ),
                                  // prefixIconConstraints: BoxConstraints(maxWidth: 45,minWidth: 40),
                                  prefixIcon:Transform.scale(
                                    scale: 1.5,
                                    child: Image.network(
                                      toImage.value.isEmpty
                                          ? snapshot.getCurrencyModel!
                                              .result![0].countryFlag
                                              .toString()
                                          : toCurrencyImage,
                                    ),
                                  ),
                              ),

                              // hint: Text(
                              //     toCode.value.isEmpty
                              //         ?"INR"
                              //         : toCurrencyCode,
                              //     style: Theme.of(context).textTheme.bodyMedium),
                              value:
                                  toCode.value.isEmpty ? "INR" : toCurrencyCode,
                              items: snapshot.getCurrencyModel!.result!
                                  .map((item) {
                                return DropdownMenuItem<String>(
                                  value: item.currencyCode,
                                  onTap: () {
                                    toImage.value = item.countryFlag!;
                                    toCode.value = item.currencyCode!;
                                    sendMoneyController.clear();
                                    receiveMoneyController.clear();
                                    selectedBeneficiary.selectCountry(
                                        item.currencyCode.toString(),
                                        fromCode.value);
                                    getExchangesNotifier.getExchangeHouseList(
                                        context: context,
                                        fromCurrency: fromCode.value.isEmpty
                                            ? "AED"
                                            : fromCode.value,
                                        //Todo: change
                                        toCurrency:
                                            item.currencyCode.toString());
                                  },
                                  child: Text(
                                    item.currencyCode.toString(),
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                );
                              }).toList(),
                              onChanged: (_) {},
                            );
                    }),
                  ],
                ),
              ),
            ],
          ),
          kSizedBox32,
          //Amount Text Field Part
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).youSend,
                      style: getRegularStyle(
                        color: ColorManager.black,
                      ),
                    ),
                    kSizedBox5,
                    TextFieldWidget(
                      controller: sendMoneyController,
                      keyboardType: TextInputType.number,
                      onEditFunction: (){
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      onChanged: (value)async {
                        receiveMoneyController.clear();
                        if (value.isNotEmpty) {
                          selectedBeneficiary.beneficiaryAmountCalculation(
                            double.parse(value),
                            getExchangesNotifier.getProductModel!,
                          );
                          await feeCalculation.getRemittanceFee(context: context,
                              feeFxId: selectedBeneficiary.getFeeFxID!,
                              amount: selectedBeneficiary.getSendAmount,
                              commissionType:"customer");
                          selectedBeneficiary.setReceiveAmount=double.parse(feeCalculation.getTotalFee);
                          selectedBeneficiary.setTransferFee =double.parse(feeCalculation.getTotalFee);
                          receiveMoneyController.text = selectedBeneficiary.getReceiveAmount.toStringAsFixed(2);
                        }else{
                          receiveMoneyController.text="0.00";
                          selectedBeneficiary.setTransferFee =0.00;
                        }


                        // if (selectedBeneficiary.getReceiveAmount <= 0) {
                        //   receiveMoneyController.text = "";
                        // } else {
                        //   receiveMoneyController.text = selectedBeneficiary
                        //       .getReceiveAmount
                        //       .toStringAsFixed(2);
                        // }
                      },

                      prefix: Padding(
                        padding: const EdgeInsets.only(left: AppPadding.p10),
                        child: Text(
                            fromCode.value.isEmpty ? "AED" : fromCurrencyCode,
                            style: getRegularStyle(color: ColorManager.grey)),
                      ),
                      key: const ValueKey('youSend'),
                      // hint: "You Send",
                      onSave: (value) {
                        sendMoneyController.text = value!;
                      },
                    ),
                  ],
                ),
              ),
              kSizedW15,
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).theyReceive,
                      style: getRegularStyle(
                        color: ColorManager.black,
                      ),
                    ),
                    kSizedBox5,
                    TextFieldWidget(
                      controller: receiveMoneyController,
                      keyboardType: TextInputType.number,
                      onEditFunction: () {},
                      // node: selectedBeneficiary.getFeeTierList != null &&
                      //         selectedBeneficiary.getMinFee != 0 &&
                      //         selectedBeneficiary.getMinFee != null
                      //     ? AlwaysDisabledFocusNode()
                      //     : null,
                      node:  AlwaysDisabledFocusNode(),
                      onChanged: (value) {
                        sendMoneyController.clear();
                        // if (value.isNotEmpty) {
                        //   selectedBeneficiary.beneficiaryReverseCalculation(
                        //       double.parse(value),
                        //       getExchangesNotifier.getProductModel!);
                        //
                        //   sendMoneyController.text = selectedBeneficiary
                        //       .getSendAmount
                        //       .toStringAsFixed(2);
                        // } else {
                        //   sendMoneyController.clear();
                        // }
                      },
                      // enableInteractiveSelection:
                      //     selectedBeneficiary.getFeeTierList != null &&
                      //             selectedBeneficiary.getMinFee != 0 &&
                      //             selectedBeneficiary.getMinFee != null
                      //         ? false
                      //         : true,
                      enableInteractiveSelection: false,
                      prefix: Padding(
                        padding: const EdgeInsets.only(left: AppPadding.p10),
                        child: Text(
                          toCode.value.isEmpty ? "INR" : toCurrencyCode,
                          style: getRegularStyle(color: ColorManager.grey),
                        ),
                      ),
                      key: const ValueKey('youSend'),
                      // hint: "You Send",
                      onSave: (value) {
                        receiveMoneyController.text = value!;
                      },
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      );
    });
  }
}
