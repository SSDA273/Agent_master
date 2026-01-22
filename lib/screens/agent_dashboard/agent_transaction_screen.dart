import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/agent/recent_transactions_notifier.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';
import '../../../../constant/font_manager.dart';
import '../../generated/l10n.dart';
import 'agent_main_screen/agent_dashboard_screen.dart';

class AgentTransactionScreen extends StatelessWidget {
  const AgentTransactionScreen({Key? key}) : super(key: key);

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
            S.of(context).earningTransactions,
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontSize: FontSize.s17,color: Colors.black),
          )),
      body: SafeArea(
        child: Consumer<AgentRecentTransactionsNotifier>(
            builder: (context, snapshot,_) {
              return snapshot.isLoading?const CircularIndicatorWidget():
              ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p12),
                  itemCount:snapshot.getTotalLength,
                  itemBuilder: (context,index) {
                    final recentData = snapshot.getRecentModel!.result![index];

                    return RecentWidget(
                      // transactionId: recentData.referenceId!,
                      //   type: recentData.referenceType!,
                      //   amount: recentData.amount!,
                      //   date: recentData.date!,
                      //   status: recentData.verify!,
                      //   customerName: recentData.referenceType == "Remittance"
                      //   ? recentData.customerName!.firstName!
                      //   : recentData.customer!.firstName!,
                      transactionId: recentData.referenceId ?? 'N/A',
                        type: recentData.referenceType ?? 'Unknown',
                        amount: recentData.amount ?? 0.0,
                        date: recentData.date ?? DateTime.now(),
                        status: recentData.verify ?? false,
                        customerName: recentData.referenceType == "Remittance"
                        ? (recentData.customerName?.firstName ?? 'Unknown')
                        : (recentData.customer?.firstName ?? 'Unknown'),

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
