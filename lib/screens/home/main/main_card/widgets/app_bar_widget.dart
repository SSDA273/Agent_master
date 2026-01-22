import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/extension/string_extension.dart';
import '../../../../../constant/api_const/app_api.dart';
import '../../../../../constant/asset_manager.dart';
import '../../../../../constant/color_manger.dart';
import '../../../../../constant/font_manager.dart';
import '../../../../../constant/style_manager.dart';
import '../../../../../core/notifier/customer/customer_profile_notifier.dart';
import '../../../../../widgets/circular_indicator_widget.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 19.0, right: 18.0, top: 10),
      child: Row(
        children: [
          Consumer2<CustomerProfileNotifier, EntityListNotifier>(
            builder: (context, customerData, agentProfile, _) {
              // Check if either is loading
              if (customerData.isLoading || agentProfile.isLoading) {
                return const Center(
                  child: CircularIndicatorWidget(),
                );
              }

              // Check if required data is available
              final bool hasCustomerData = customerData.getCustomerProfileModel?.result != null;
              final bool hasAgentData = agentProfile.getEntityList?.result != null;

              if (!hasCustomerData || !hasAgentData) {
                return const Center(
                  child: CircularIndicatorWidget(),
                );
              }

              return Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, profileRoute),
                    child: SizedBox(
                      width: 46.w,
                      child: Stack(
                        children: [
                          // Customer profile image
                          Positioned(
                            left: 18.w,
                            child: ClipOval(
                              child: Container(
                                height: 30,
                                width: 30,
                                padding: const EdgeInsets.all(2),
                                color: Colors.white,
                                child: ClipOval(
                                  child: customerData.getCustomerImage != null && 
                                         customerData.getCustomerImage!.isNotEmpty
                                      ? Image.network(
                                          "${AppAPI.baseUrl}/files?key=${customerData.getCustomerImage}",
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: Colors.grey[300],
                                              child: const Icon(Icons.person),
                                            );
                                          },
                                        )
                                      : Container(
                                          color: Colors.grey[300],
                                          child: const Icon(Icons.person),
                                        ),
                                ),
                              ),
                            ),
                          ),
                          // Agent profile image
                          ClipOval(
                            child: Container(
                              height: 30,
                              width: 30,
                              padding: const EdgeInsets.all(2),
                              color: Colors.white,
                              child: ClipOval(
                                child: (agentProfile.getEntityList?.result?.profileImage?.isNotEmpty ?? false)
                                // child: agentProfile.getEntityList?.result?.profileImage != null && 
                                //        agentProfile.getEntityList!.result!.profileImage!.isNotEmpty
                                    ? Image.network(
                                        "${AppAPI.baseUrl}/files?key=${agentProfile.getEntityList?.result?.profileImage}",
                                        //"${AppAPI.baseUrl}/files?key=${agentProfile.getEntityList!.result!.profileImage}",
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.person),
                                          );
                                        },
                                      )
                                    : Container(
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.person),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  kSizedW10,
                  SizedBox(
                    width: 230,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            "${agentProfile.fullName?.capitalize() ?? 'Agent'} ",
                            overflow: TextOverflow.ellipsis,
                            style: getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s20),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            "on\nbehalf of",
                            textAlign: TextAlign.center,
                            style: getBoldStyle(
                                color: ColorManager.grey3,
                                fontSize: FontSize.s10),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            " ${customerData.getCustomerProfileModel?.result?.firstName?.capitalize() ?? 'Customer'}",
                            style: getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s20),
                            overflow: TextOverflow.ellipsis,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          const Spacer(),
          IconButton(
              onPressed: () {
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => const InboxScreen()));
              },
              icon: Stack(
                children: [
                  SvgPicture.asset(
                    ImageAssets.notification,
                    height: 20.71,
                    width: 20.71,
                  ),
                  Positioned(
                      right: 0,
                      child: Icon(
                        Icons.brightness_1,
                        color: ColorManager.secondary,
                        size: 7,
                      ))
                ],
              )),
        ],
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:provider/provider.dart';
// import 'package:unitey_agent/constant/app_routes.dart';
// import 'package:unitey_agent/constant/constants.dart';
// import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
// import 'package:unitey_agent/extension/string_extension.dart';
// import '../../../../../constant/api_const/app_api.dart';
// import '../../../../../constant/asset_manager.dart';
// import '../../../../../constant/color_manger.dart';
// import '../../../../../constant/font_manager.dart';
// import '../../../../../constant/style_manager.dart';
// import '../../../../../core/notifier/customer/customer_profile_notifier.dart';
// import '../../../../../widgets/circular_indicator_widget.dart';

// class AppBarWidget extends StatelessWidget {
//   const AppBarWidget({
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final agentProfile =
//         Provider.of<EntityListNotifier>(context, listen: false);

//     return Padding(
//       padding: const EdgeInsets.only(left: 19.0, right: 18.0, top: 10),
//       child: Row(
//         children: [
//           Consumer<CustomerProfileNotifier>(builder: (context, data, _) {
//             return data.isLoading == true
//                 ? const Center(
//                     child: CircularIndicatorWidget(),
//                   )
//                 : Row(
//                     children: [
//                       InkWell(
//                         onTap: () => Navigator.pushNamed(context, profileRoute),
//                         child: SizedBox(
//                           width: 46.w,
//                           child: Stack(
//                             children: [
//                               Positioned(
//                                 left: 18.w,
//                                 child: ClipOval(
//                                   child: Container(
//                                     height: 30,
//                                     width: 30,
//                                     padding: const EdgeInsets.all(2),
//                                     color: Colors.white,
//                                     child: ClipOval(
//                                       child: Image.network(
//                                         "${AppAPI.baseUrl}/files?key=${data.getCustomerImage}",
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               ClipOval(
//                                 child: Container(
//                                   height: 30,
//                                   width: 30,
//                                   padding: const EdgeInsets.all(2),
//                                   color: Colors.white,
//                                   child: ClipOval(
//                                     child: Image.network(
//                                       "${AppAPI.baseUrl}/files?key=${agentProfile.getEntityList!.result!.profileImage ?? ""}",
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       //         InkWell(
//                       //           onTap:(){},
//                       //           // =>Navigator.pushNamed(context, profileRoute),
//                       //           child: CircleAvatar(
//                       //             backgroundColor: const Color(0xFFFD5BAA).withOpacity(0.4),
//                       //             radius: 18,
//                       //           //todo:Uncomment when API integration start
//                       //             backgroundImage: data.getCustomerImage!.isEmpty ?null:NetworkImage(
//                       //               "${AppAPI.baseUrl}/files?key=${data.getCustomerImage}",
//                       //             ),
//                       //             child: data.getCustomerImage!.isEmpty ?SvgPicture.asset(
//                       //   ImageAssets.profile,
//                       //   height: 15.15,
//                       //   width: 11.65,
//                       // ): null,
//                       //           ),
//                       //         ),
//                       // child: SvgPicture.asset(
//                       //   ImageAssets.profile,
//                       //   height: 15.15,
//                       //   width: 11.65,
//                       // ),
//                       //         ),
//                       kSizedW10,
//                       SizedBox(
//                         width:230,
//                         child: Row(
//                           crossAxisAlignment:CrossAxisAlignment.end,
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 "${agentProfile.fullName?.capitalize()} ",
//                                 overflow: TextOverflow.ellipsis,
//                                 style: getBoldStyle(
//                                     color: ColorManager.white,
//                                     fontSize: FontSize.s20),
//                               ),
//                             ),
//                             Flexible(
//                               child: Text(
//                                 "on\nbehalf of",
//                                 textAlign: TextAlign.center,
//                                 style: getBoldStyle(
//                                     color: ColorManager.grey3,
//                                     fontSize: FontSize.s10),
//                               ),
//                             ),
//                             Flexible(
//                               child: Text(
//                                 " ${data.getCustomerProfileModel!.result!.firstName?.capitalize() ?? ""}",
//                                 style: getBoldStyle(
//                                     color: ColorManager.white,
//                                     fontSize: FontSize.s20),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       //           RichText(
//                       //   text: TextSpan(children: [
//                       //
//                       //     TextSpan(
//                       //       text: agentProfile.fullName.capitalize()
//                       //       ,
//                       //       style: getBoldStyle(color: ColorManager.white,fontSize: FontSize.s20),
//                       //     ),
//                       //     TextSpan(
//                       //           text:" on behalf of "
//                       //       ,
//                       //           style: getBoldStyle(color: ColorManager.grey3,fontSize: FontSize.s10),
//                       //     ),
//                       //
//                       //     TextSpan(
//                       //       text:data.getCustomerProfileModel!.result!.firstName
//                       //           ?.capitalize()??
//                       //           "" ,
//                       //       style: getBoldStyle(color: ColorManager.white,fontSize: FontSize.s20),
//                       //     ) ,
//                       //   ]),
//                       // ),
//                     ],
//                   );
//           }),
//           const Spacer(),
//           IconButton(
//               onPressed: () {
//                 // Navigator.push(
//                 //     context,
//                 //     MaterialPageRoute(
//                 //         builder: (context) => const InboxScreen()));
//               },
//               icon: Stack(
//                 children: [
//                   SvgPicture.asset(
//                     ImageAssets.notification,
//                     height: 20.71,
//                     width: 20.71,
//                   ),
//                   Positioned(
//                       right: 0,
//                       child: Icon(
//                         Icons.brightness_1,
//                         color: ColorManager.secondary,
//                         size: 7,
//                       ))
//                 ],
//               )),
//         ],
//       ),
//     );
//   }
// }
