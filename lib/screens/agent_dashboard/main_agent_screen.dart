import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/agent/agent_balance_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/bills_report_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/customer_transaction_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/recent_transactions_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/remittance_report_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/models/push_notification_model/push_notification_model.dart';
import 'package:unitey_agent/screens/agent_dashboard/agent_main_screen/agent_dashboard_screen.dart';
import 'package:unitey_agent/screens/entity_selection/entity_selection_screen.dart';
import 'package:unitey_agent/screens/widgets/push_notification_widget.dart';

import '../../core/notifier/agent/users_report_notifier.dart';
import 'agent_logout_screen.dart';

class MainAgentScreen extends StatefulWidget {
  const MainAgentScreen({Key? key}) : super(key: key);

  @override
  State<MainAgentScreen> createState() => _MainAgentScreenState();
}

class _MainAgentScreenState extends State<MainAgentScreen> {

//Firebase messaging
  late final FirebaseMessaging _messaging;
  late int _totalNotificationCounter;
  PushNotificationModel? _pushNotificationModel;

  //Here we have three state in notification
  //not determine(null), granted(true) and decline(false)

  //    Firebase message on Foreground
  void registerNotification() async {
    // await Firebase.initializeApp();
    _messaging = FirebaseMessaging.instance;

    NotificationSettings _settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    if (_settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("User granted the permission");

      FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
        PushNotificationModel notificationModel = PushNotificationModel(
            title: remoteMessage.notification!.title,
            body: remoteMessage.notification!.body,
            dataTitle: remoteMessage.data['title'],
            dataBody: remoteMessage.data['body']);

        setState(() {
          _totalNotificationCounter++;
          _pushNotificationModel = notificationModel;
        });

        if (notificationModel != null) {
          showOverlayNotification((context) {
            return PushNotificationCustomWidget(
              title: _pushNotificationModel!.title!,
              body: _pushNotificationModel!.body!,
              leading: Image.asset("assets/images/mercury.png"),
              onReplay: () {
                OverlaySupportEntry.of(context)
                    ?.dismiss(); //use OverlaySupportEntry to dismiss overlay
                toast('you checked this message');
              },
            );
          },
              duration: Duration(seconds: 5));

          // //Second Approach
          // showSimpleNotification(
          //   Text(_pushNotificationModel!.title!),
          //   leading: Image.asset("assets/images/shukria.png"),
          //   subtitle: Text(_pushNotificationModel!.body!),
          //   background: ColorManager.secondaryDark,
          //   duration: Duration(seconds: 10),
          //   contentPadding: EdgeInsets.symmetric(
          //       vertical: AppPadding.p24, horizontal: AppPadding.p24),
          // );
        }
      });
    } else {
      print("permission declined user");
    }
  }

//Firebase message on terminated app
//   checkForInitialMessage() async {
//     await Firebase.initializeApp();
//     RemoteMessage? initialMessage =
//         await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {
//       PushNotificationModel notificationModel = PushNotificationModel(
//           title: initialMessage.notification!.title,
//           body: initialMessage.notification!.body,
//           dataTitle: initialMessage.data['title'],
//           dataBody: initialMessage.data['body']);
//
//       setState(() {
//         _totalNotificationCounter++;
//         _pushNotificationModel = notificationModel;
//       });
//     }
//   }

  int index = 0;

  @override
  void initState() {
    //to get firebase token
    FirebaseMessaging.instance.getToken().then((value) {
      print("Firebase token is : $value");
    });

    //    Firebase message on background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      PushNotificationModel notificationModel = PushNotificationModel(
          title: message.notification!.title,
          body: message.notification!.body,
          dataTitle: message.data['title'],
          dataBody: message.data['body']);

      setState(() {
        _totalNotificationCounter++;
        _pushNotificationModel = notificationModel;
      });
    });
    //Firebase message on app use
    registerNotification();
    //Firebase message on terminated stage
    // checkForInitialMessage();
    _totalNotificationCounter = 0;
    // scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _asyncMethod();
    });
    super.initState();
  }
  _asyncMethod()async{
    await Provider.of<EntityListNotifier>(context, listen: false)
        .getEntityLists(context: context);
    await Provider.of<AgentBalanceNotifier>(context,listen: false).getBalanceDetails(context: context);


    //Bills Report
    await Provider.of<BillsReportNotifier>(context,listen: false).getBillsReport(context: context, fromDate: DateTime.now(), toDate: DateTime.now(), type: 1);
    await Provider.of<BillsReportNotifier>(context,listen: false).getBillsReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 7)), toDate: DateTime.now(), type: 2);
    await Provider.of<BillsReportNotifier>(context,listen: false).getBillsReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 30)), toDate: DateTime.now(), type: 3);

    //Users Report
    await Provider.of<UsersReportNotifier>(context,listen: false).getUsersReport(context: context, fromDate: DateTime.now(), toDate: DateTime.now(), type: 1);
    await Provider.of<UsersReportNotifier>(context,listen: false).getUsersReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 7)), toDate: DateTime.now(), type: 2);
    await Provider.of<UsersReportNotifier>(context,listen: false).getUsersReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 30)), toDate: DateTime.now(), type: 3);

    //Remittance Report
    await Provider.of<RemittanceReportNotifier>(context,listen: false).getRemittanceReport(context: context, fromDate: DateTime.now(), toDate: DateTime.now(), type: 1);
    await Provider.of<RemittanceReportNotifier>(context,listen: false).getRemittanceReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 7)), toDate: DateTime.now(), type: 2);
    await Provider.of<RemittanceReportNotifier>(context,listen: false).getRemittanceReport(context: context, fromDate: DateTime.now().subtract(const Duration(days: 30)), toDate: DateTime.now(), type: 3);


    await Provider.of<CustomerTransactionsNotifier>(context,listen: false).getCustomerTransactions(context: context);
    await Provider.of<AgentRecentTransactionsNotifier>(context,listen: false).getRecentTransactions(context: context);
  }

  int pageIndex = 0;

  final pages = [
    const AgentDashBoardScreen(),
    const EntitySelectionScreen(),
    const AgentLogoutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   leading: Icon(
      //     Icons.menu,
      //     color: Theme.of(context).primaryColor,
      //   ),
      //   title: Text(
      //     "Geeks For Geeks",
      //     style: TextStyle(
      //       color: Theme.of(context).primaryColor,
      //       fontSize: 25,
      //       fontWeight: FontWeight.w600,
      //     ),
      //   ),
      //   centerTitle: true,
      //   backgroundColor: Colors.white,
      // ),
      body: pages[pageIndex],
      bottomNavigationBar: buildMyNavBar(context),
    );
  }

  Container buildMyNavBar(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
              });
            },
            icon: pageIndex == 0
                ? const Icon(
              Icons.home_filled,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.home_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 1;
              });
            },
            icon: pageIndex == 1
                ? const Icon(
              Icons.payments,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.payments_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 2;
              });
            },
            icon: pageIndex == 2
                ? const Icon(
              Icons.logout,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.logout_rounded,
              color: Colors.white,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }
}
