import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/screens/home/main/main_international_recharge/recharge_number_screen.dart';
import '../../../../constant/asset_manager.dart';
import '../../../../constant/color_manger.dart';
import '../../../../constant/font_manager.dart';
import '../../../../constant/style_manager.dart';
import '../../../../constant/values_manger.dart';
import '../../../../core/notifier/bill/international/international_circle_notifier.dart';
import '../../../../core/notifier/bill/international/international_country_notifier.dart';
import '../../../../core/notifier/bill/international/international_operator_notifier.dart';
import '../../../../core/notifier/remittance/currency_list_notifier.dart';
import '../../../../provider/international_bill_selector.dart';
import '../../../../widgets/circular_indicator_widget.dart';

class CountrySelectScreen extends StatelessWidget {
  const CountrySelectScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final internationalCountry = Provider.of<InternationalCountryNotifier>(context,listen: false).getCountryList;
    final countryDetails = Provider.of<CurrencyListNotifier>(context,listen: false).getCurrencyModel;
    final selectInternationalBill =
    Provider.of<InternationalBillSelector>(context, listen: false);
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Stack(
        children: [
          Column(
            children: [
              //App Bar Widget
              Container(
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
                      "Select Country",
                      style: getSemiBoldStyle(
                          color: ColorManager.white, fontSize: FontSize.s16),
                    )
                  ],
                ),
              ),
              kSizedBox12,
              GridView.count(
                shrinkWrap: true,
                childAspectRatio: 1.4,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                padding:  EdgeInsets.fromLTRB( AppPadding.p12,AppPadding.p12,AppPadding.p12.w,AppPadding.p12.w),
                mainAxisSpacing: 14.h,
                crossAxisSpacing: 20.w,
                children: internationalCountry.map((e) {
                  for( var data in countryDetails!.result!){
                    if(e == data.countryCode){
                      return     InkWell(
                        onTap: ()async {
                          showDialog(
                              context: context, builder: (context){
                            return const CircularIndicatorWidget();
                          });
                          await Provider.of<InternationalOperatorNotifier>(context, listen: false)
                              .getOperator(context: context, country: e);
                          await Provider.of<InternationalCircleNotifier>(context, listen: false)
                              .getCircle(context: context, country: e);
                          selectInternationalBill.selectCurrency(currency: data.currencyCode??"",prefixCode: data.countryCallCode??"");
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>  RechargeNumberScreen(title:data.countryName! ,)));
                        },
                        child: Container(
                          // margin: EdgeInsets.symmetric(horizontal: AppMargin.m12,vertical: AppMargin.m8),
                          // padding: EdgeInsets.symmetric(horizontal: AppPadding.p12,vertical: AppPadding.p12),
                          decoration:
                          BoxDecoration(
                              color: ColorManager.backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(

                                child: SvgPicture.network("https://flagcdn.com/${data.countryCode!.toLowerCase()}.svg"),
                                height: 40,
                                width: 65,
                              ),
                              // CircleAvatar(),

                              kSizedBox10,
                              Text(
                                data.countryName!,
                                style: getSemiBoldStyle(
                                    color: ColorManager.black, fontSize: FontSize.s16),
                              )
                            ],
                          ),
                        ),
                      );
                    }
                  }
                  return kSizedBox;
                }).toList(),
              ),


            ],
          ),
          Positioned(
              bottom: 0, right: 0, child: Image.asset(ImageAssets.billsBg)),
        ],
      ),
    );
  }
}
