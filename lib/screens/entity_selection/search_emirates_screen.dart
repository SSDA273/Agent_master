import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_auth_otp_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/customer_list_notifier.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/screens/entity_selection/user_otp_screen.dart';
import 'package:unitey_agent/screens/entity_selection/widget/obo_otp_screen.dart';
import 'package:unitey_agent/screens/entity_selection/widget/page_indicator.dart';

import '../../generated/l10n.dart';


class SearchEmiratesScreen extends StatelessWidget {
  SearchEmiratesScreen({Key? key, required this.entityId}) : super(key: key);
  final String entityId;
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchCustomerNotifier = Provider.of<CustomerListNotifier>(context);
    final agentInfoNotifier = Provider.of<EntityListNotifier>(context,listen: false);
    final sendOTP =
        Provider.of<CustomerAuthOTPNotifier>(context, listen: false);
    return Scaffold(
      backgroundColor:const Color(0xFF331535),
      body: SafeArea(
          child: Column(
        children: [
          Container(
            height: 220.0,
            padding: EdgeInsets.only(left: 24.0, right: 24, top: 10),
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                   Align(
                    alignment: Alignment.centerRight,
                    child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      backgroundImage: NetworkImage(
                        // "https://t4.ftcdn.net/jpg/03/64/21/11/360_F_364211147_1qgLVxv1Tcq0Ohz3FawUfrtONzz8nq3e.jpg",
                          "${AppAPI.baseUrl}/files?key=${agentInfoNotifier.getEntityList!.result!.profileImage??""}",
                      ),
                    ),
                  ),
                  const PageIndicator(activePage: 2),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "${S.of(context).hi} ${agentInfoNotifier.fullName},",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.77),
                      fontSize: 22.0,
                    ),
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  Text(
                    S.of(context).chooseEmID,
                    style:getSemiBoldStyle(color: ColorManager.white,fontSize: FontSize.s26)
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CupertinoSearchTextField(
                      placeholder:  S.of(context).searchEmID,
                      controller: searchController,
                      onChanged: (value) {
                        context.read<CustomerListNotifier>().getCustomerLists(
                            context: context,
                            entityId: entityId,
                            emiratesID: value);
                        print(value);
                      },
                      padding:
                          EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                    ),
                    searchController.text.isNotEmpty &&
                            searchCustomerNotifier.getTotalLength == 0
                        ? SizedBox()
                        : const SizedBox(
                            height: 20,
                          ),
                    searchController.text.isNotEmpty &&
                            searchCustomerNotifier.getTotalLength == 0
                        ? Container(
                            child: Center(
                              child: Column(
                                children: [
                                  Image.asset(
                                    "assets/images/notFound.png",
                                    height: 170,
                                  ),
                                  Text(
                                    S.of(context).noRecordsFound,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(
                                            color: Colors.black54,
                                            fontSize: 26),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : searchCustomerNotifier.isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                color: Colors.black,
                              ))
                            : SizedBox(
                      height: MediaQuery.of(context).size.height/2.3,
                              child: ListView.builder(

                                  shrinkWrap: true,
                                  itemCount: searchController.text.isEmpty
                                      ? 0
                                      : searchCustomerNotifier.getTotalLength,
                                  itemBuilder: (context, index) {
                                    final customerInfo = searchCustomerNotifier
                                        .getCustomerList!.result![index];
                                    return InkWell(
                                      onTap: () async {
                                        FocusManager.instance.primaryFocus!
                                            .unfocus();
                                        await sendOTP.sendOTP(
                                            context: context,
                                            customerId: customerInfo.id!).then((_){
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (context)=> UserOTPScreen(
                                                    mobileNumber: customerInfo.mobileNumber!,
                                                    customerId:customerInfo.id!,
                                                  )));
                                        });

                                      },
                                      child: Container(
                                        height: 70,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            boxShadow: const [
                                              BoxShadow(
                                                  color: Colors.black45,
                                                  spreadRadius: 0.5,
                                                  blurRadius: 1)
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                                width: 70,
                                                height: 70,
                                                child:customerInfo.profileImage!.isEmpty?Image.network("https://t3.ftcdn.net/jpg/03/46/83/96/360_F_346839683_6nAPzbhpSkIpb8pmAwufkC7c5eD7wYws.jpg"): Image.network(
                                                  "${AppAPI.baseUrl}/files?key=${customerInfo.profileImage}",
                                                  fit: BoxFit.cover,
                                                )),
                                            Expanded(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12.0,
                                                        vertical: 8),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      customerInfo.firstName
                                                          .toString(),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall!
                                                          .copyWith(fontSize: 20),
                                                    ),
                                                    Text(
                                                        customerInfo.mobileNumber!
                                                            .replaceAll(
                                                                RegExp(
                                                                    r'.(?=.{2})'),
                                                                'X'),
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .headlineSmall),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                            ),
                  ],
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }

  Future<String?> _showModal(
      {required BuildContext context,
      required String customerId,
      required String mobileNo}) async {
    final String? data = await showModalBottomSheet<String>(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      context: context,
      builder: (BuildContext context) {
        return OBOOTPScreen(
          customerId: customerId,
          mobileNo: mobileNo,
        );
      },
    );
    return data;
  }
}
