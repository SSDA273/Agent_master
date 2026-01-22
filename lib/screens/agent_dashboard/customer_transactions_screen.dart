import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/agent/customer_transaction_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/recent_transactions_notifier.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import '../../../../constant/font_manager.dart';
import '../../generated/l10n.dart';
import 'agent_main_screen/agent_dashboard_screen.dart';

class CustomerTransactionScreen extends StatelessWidget {
  const CustomerTransactionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.adaptive.arrow_back,
              color: Colors.black,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          centerTitle: false,
          titleSpacing: 0,
          backgroundColor: Colors.transparent,
          title: Text(
            "Recent Transaction",
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontSize: FontSize.s17,color: Colors.black),
          )),
      body: SafeArea(
        child: Consumer<CustomerTransactionsNotifier>(
            builder: (context, snapshot,_) {
              return snapshot.isLoading?const CircularIndicatorWidget():
              ListView.separated(
                  shrinkWrap: true,
                  padding:const  EdgeInsets.symmetric(horizontal: AppPadding.p12),
                  itemCount:snapshot.getTotalLength,
                  itemBuilder: (context,index) {
                    final recentCustomer = snapshot.getCustomerModel!.result![index];
                    return RecentWidget(
                      // transactionId: recentCustomer.transactionId!,
                      // type: recentCustomer.transactionType!,
                      // amount: recentCustomer.transactionType == "remittance"? (recentCustomer.remittanceInfo!.amountSent!+ recentCustomer.remittanceInfo!.totalFee!):(recentCustomer.billsInfo!.debitAmount!+ recentCustomer.billsInfo!.totalFee!),
                      // status: true,
                      // date: recentCustomer.date!,
                      // customerName: recentCustomer.customer!.firstName!,
                      transactionId: recentCustomer.transactionId ?? 'N/A',
                      type: recentCustomer.transactionType ?? 'Unknown',
                      amount: recentCustomer.transactionType == "remittance"
                          ? ((recentCustomer.remittanceInfo?.amountSent ?? 0.0) + (recentCustomer.remittanceInfo?.totalFee ?? 0.0))
                          : ((recentCustomer.billsInfo?.debitAmount ?? 0.0) + (recentCustomer.billsInfo?.totalFee ?? 0.0)),
                      status: true,
                      date: recentCustomer.date ?? DateTime.now(),
                      customerName: recentCustomer.customer?.firstName ?? 'Unknown',
                    );
                  },
                  separatorBuilder:(context,_) {
                    return kSizedBox10;
                  }
              );
            }
        ),
      ),
    );
  }
}

