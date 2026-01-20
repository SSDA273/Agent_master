import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/core/notifier/account_details_notifier.dart';
import 'package:unitey_agent/core/notifier/beneficiary/beneficiary_list_notifier.dart';
import 'package:unitey_agent/core/notifier/bill/bill_list_notifier.dart';
import 'package:unitey_agent/core/notifier/billers/billers_list_notifier.dart';
import 'package:unitey_agent/core/notifier/customer/customer_profile_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_info_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/currency_list_notifier.dart';
import 'package:unitey_agent/core/notifier/remittance/exchange_house_list_provider.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/screens/home/home_screen.dart';
import 'package:unitey_agent/screens/widgets/tab_bar_widget.dart';
import '../generated/l10n.dart';
import 'logout_screen.dart';

// late  final ScrollController scrollController;
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  @override
  void initState() {
    // scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _asyncMethod();
    });
    super.initState();
  }

  _asyncMethod() async {
    await Provider.of<CustomerProfileNotifier>(context, listen: false)
        .getCustomerDetails(context: context);
    await Provider.of<AccountDetailsNotifier>(context, listen: false)
        .getAccountDetails(context: context);
    await Provider.of<CurrencyListNotifier>(context, listen: false)
        .getCurrencyList(context: context);
    await Provider.of<BeneficiaryListNotifier>(context, listen: false)
        .getBeneficiaryList(context: context);

    // await Provider.of<ColorsNotifier>(context, listen: false)
    //     .getColors(context: context);

    await Provider.of<ExchangeHouseListNotifier>(context, listen: false)
        .getExchangeHouseList(
            context: context, fromCurrency: 'AED', toCurrency: 'INR');

    await Provider.of<BillerListNotifier>(context, listen: false)
        .getBillerList(context: context);

    await Provider.of<BillListNotifier>(context, listen: false)
        .getBillList(context: context,isInternational: false);
    await Provider.of<BillListNotifier>(context, listen: false)
        .getBillList(context: context,isInternational: true);
    await Provider.of<EntityInfoNotifier>(context, listen: false)
        .getEntityInfo(context: context);

  }

  final pages = <Widget>[
    HomeScreen(),
    const LogoutScreen(),
    // const SendMoneyScreen(),
  ];

  Future<bool> showExitPopup() async {
    final CacheService cache = CacheService();
    return await showDialog(
          //show confirm dialogue
          //the return value will be from "Yes" or "No" options
          context: context,
          builder: (context) => AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            title: Text(
              S.of(context).signoutYourAccount,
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
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    S.of(context).cancel,
                    style: getSemiBoldStyle(
                        color: ColorManager.primary, fontSize: FontSize.s16),
                  )),
              TextButton(
                  onPressed: () async {
                    await cache.deleteCache(key: "aToken");
                    // SystemNavigator.pop();
                    Navigator.of(context).pop(true);

                  },
                  child: Text(
                    S.of(context).signout,
                    style: getSemiBoldStyle(
                        color: ColorManager.primary, fontSize: FontSize.s16),
                  )),
            ],
          ),
        ) ??
        false; //if showDialouge had returned null, then return false
  }

  // @override
  // void dispose() {
  //   scrollController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    print(ColorManager.primary);
    return Scaffold(
      extendBody: true,
      body: pages[index],
      bottomNavigationBar: TabBarMaterialWidget(
        index: index,
        onChangedTab: onChangedTab,
      ),
    );
  }

  void onChangedTab(int index) {
    setState(() {
      this.index = index;
    });
    //It's used to scroll to top when we click the home button again
    // if(index==0 && scrollController.hasClients){
    //   scrollController.animateTo(0.0, duration:const  Duration(milliseconds: 1000), curve: Curves.easeInOutCubicEmphasized );
    // }
  }
}
