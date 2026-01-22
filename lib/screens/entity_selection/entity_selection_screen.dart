import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/screens/entity_selection/search_emirates_screen.dart';
import 'package:unitey_agent/screens/entity_selection/widget/page_indicator.dart';

import '../../generated/l10n.dart';

class EntitySelectionScreen extends StatefulWidget {
  const EntitySelectionScreen({Key? key}) : super(key: key);

  @override
  State<EntitySelectionScreen> createState() => _EntitySelectionScreenState();
}

class _EntitySelectionScreenState extends State<EntitySelectionScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 6),
              padding: EdgeInsets.only(left: 24.0, right: 24, top: 10),
              child: Container(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Align(
                      alignment: Alignment.centerRight,
                      child: Consumer<EntityListNotifier>(
                          builder: (context, snapshot, _) {
                            return snapshot.isLoading
                                ? SizedBox()
                                : CircleAvatar(
                                    backgroundColor: Colors.transparent,
                                    backgroundImage: (snapshot.getEntityList?.result?.profileImage?.isNotEmpty == true)
                                        ? NetworkImage("${AppAPI.baseUrl}/files?key=${snapshot.getEntityList?.result?.profileImage}")
                                        : null,
                                    child: (snapshot.getEntityList?.result?.profileImage?.isNotEmpty != true)
                                        ? Icon(Icons.person, color: Colors.white)
                                        : null,
                                  );
                        }
                      ),
                    ),
                    const PageIndicator(activePage: 1),
                    const SizedBox(
                      height: 20,
                    ),
                    Consumer<EntityListNotifier>(
                        builder: (context, snapshot, _) {
                          return snapshot.isLoading
                              ? SizedBox()
                              : Text(
                          "${S.of(context).hi} ${snapshot.fullName ?? 'Agent'},",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.77),
                            fontSize: 22.0,
                          ),
                        );
                      }
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text(
                      S.of(context).chooseEntity,
                      style: getSemiBoldStyle(color: ColorManager.white,fontSize: FontSize.s26)
                    ),
                    SizedBox(
                      height: 18.0,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40.0),
                      topRight: Radius.circular(40.0),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 10,),
                      Expanded(
                        child: Consumer<EntityListNotifier>(
                          builder: (context, snapshot, _) {
                            print("length ${snapshot.getTotalLength}");
                            return snapshot.isLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : ListView.builder(
                                    itemCount: snapshot.getTotalLength,
                                    itemBuilder: (context, index) {
                                      final entityInfo = snapshot.getEntityList?.result?.entities?[index].id;
                                      if (entityInfo == null) {
                                        return SizedBox.shrink(); // Skip if entityInfo is null
                                      }
                                      return InkWell(
                                        onTap: () {
                                          final entityId = entityInfo.id?.toString();
                                          if (entityId != null) {
                                            Navigator.of(context).push(SecondPageRoute(entityId: entityId));
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 15),
                                          child: Row(
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: Colors.transparent,
                                                backgroundImage: (entityInfo.logo?.isNotEmpty == true)
                                                    ? NetworkImage("${AppAPI.baseUrl}/files?key=${entityInfo.logo}")
                                                    : null,
                                                radius: 20,
                                                child: (entityInfo.logo?.isNotEmpty != true)
                                                    ? Icon(Icons.business, color: Colors.grey)
                                                    : null,
                                              ),
                                              const SizedBox(
                                                width: 15,
                                              ),
                                              Text(
                                                entityInfo.name ?? 'Unknown Entity',
                                                overflow: TextOverflow.ellipsis,
                                                style: getSemiBoldStyle(color: ColorManager.black),
                                              ),
                                             const Spacer(),
                                              const Icon(
                                                Icons.arrow_right_rounded,
                                                size: 30,
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    });
                          },
                        ),
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPageRoute extends CupertinoPageRoute {
  SecondPageRoute({required String entityId})
      : super(builder: (BuildContext context) =>  SearchEmiratesScreen(entityId: entityId,));

  // OPTIONAL IF YOU WISH TO HAVE SOME EXTRA ANIMATION WHILE ROUTING
  // @override
  // Widget buildPage(BuildContext context, Animation<double> animation,
  //     Animation<double> secondaryAnimation) {
  //   return FadeTransition(
  //       opacity: animation, child:  SearchEmiratesScreen(entityId: ,));
  // }
}




//comment the old code below

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:unitey_agent/constant/api_const/app_api.dart';
// import 'package:unitey_agent/constant/app_routes.dart';
// import 'package:unitey_agent/constant/color_manger.dart';
// import 'package:unitey_agent/constant/font_manager.dart';
// import 'package:unitey_agent/constant/style_manager.dart';
// import 'package:unitey_agent/constant/values_manger.dart';
// import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
// import 'package:unitey_agent/screens/entity_selection/search_emirates_screen.dart';
// import 'package:unitey_agent/screens/entity_selection/widget/page_indicator.dart';

// import '../../generated/l10n.dart';

// class EntitySelectionScreen extends StatefulWidget {
//   const EntitySelectionScreen({Key? key}) : super(key: key);


//   @override
//   State<EntitySelectionScreen> createState() => _EntitySelectionScreenState();
// }

// class _EntitySelectionScreenState extends State<EntitySelectionScreen> {


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorManager.primaryDark,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Container(
//               margin: EdgeInsets.only(bottom: 6),
//               padding: EdgeInsets.only(left: 24.0, right: 24, top: 10),
//               child: Container(
//                 width: double.infinity,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                      Align(
//                       alignment: Alignment.centerRight,
//                       child: Consumer<EntityListNotifier>(
//                           builder: (context, snapshot, _) {
//                             return snapshot.isLoading
//                                 ? SizedBox()
//                                 :CircleAvatar(

//                               backgroundColor: Colors.transparent,
//                             backgroundImage: NetworkImage(
//                               "${AppAPI.baseUrl}/files?key=${snapshot.getEntityList!.result!.profileImage??""}",
//                             ),
//                           );
//                         }
//                       ),
//                     ),
//                     const PageIndicator(activePage: 1),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     Consumer<EntityListNotifier>(
//                         builder: (context, snapshot, _) {
//                           return snapshot.isLoading
//                               ? SizedBox()
//                               : Text(
//                           "${S.of(context).hi} ${snapshot.fullName},",
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.77),
//                             fontSize: 22.0,
//                           ),
//                         );
//                       }
//                     ),
//                     SizedBox(
//                       height: 20.0,
//                     ),
//                     //Account Balance Widget
//                     // InkWell(
//                     //   onTap: (){
//                     //     Navigator.pushNamed(context, agentTransactionRoute);
//                     //   },
//                     //   splashColor: Colors.transparent,
//                     //   highlightColor: Colors.transparent,
//                     //   child: Row(
//                     //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     //     children: <Widget>[
//                     //       RichText(
//                     //           text: TextSpan(children: [
//                     //             TextSpan(
//                     //                 text: "Agent Account Balance\n",
//                     //                 style: getRegularStyle(color:const  Color(0xFFA262A5),fontSize: FontSize.s14)),
//                     //             TextSpan(
//                     //                 text: "4,324.00 AED",
//                     //                 style: getBoldStyle(color: const Color(0xFFF4B277),fontSize: FontSize.s28,)),
//                     //           ])),
//                     //       Icon(
//                     //         Icons.arrow_forward_ios,
//                     //         color: Colors.white,
//                     //         size: 18,
//                     //       ),
//                     //     ],
//                     //   ),
//                     // ),
//                     // SizedBox(
//                     //   height: 25.0,
//                     // ),
//                     Text(
//                       S.of(context).chooseEntity,
//                       style: getSemiBoldStyle(color: ColorManager.white,fontSize: FontSize.s26)
//                     ),
//                     SizedBox(
//                       height: 18.0,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(40.0),
//                       topRight: Radius.circular(40.0),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // CupertinoSearchTextField(
//                       //   placeholder: "Search Entity",
//                       //   // controller: searchController,
//                       //   onChanged: (value) {
//                       //     // context.read<CustomerListNotifier>().getCustomerLists(context: context, entityId: entityId,emiratesID: value);
//                       //     print(value);
//                       //   },
//                       //   padding:
//                       //   EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//                       // ),
//                       SizedBox(height: 10,),
//                       Expanded(
//                         child: Consumer<EntityListNotifier>(
//                           builder: (context, snapshot, _) {
//                             print("length ${snapshot.getTotalLength}");
//                             return snapshot.isLoading
//                                 ? const Center(
//                                     child: CircularProgressIndicator(),
//                                   )
//                                 : ListView.builder(
//                                     itemCount: snapshot.getTotalLength,
//                                     itemBuilder: (context, index) {
//                                       final entityInfo = snapshot
//                                           .getEntityList!.result!.entities![index].id;
//                                       return InkWell(
//                                         onTap: () {
//                                           Navigator.of(context)
//                                               .push(SecondPageRoute(entityId: entityInfo!.id.toString()));
// // Navigator.push(context, MaterialPageRoute(builder: (context)=>const SearchEmiratesScreen(), ));
//                                         },
//                                         child: Container(
//                                           padding: EdgeInsets.symmetric(vertical: 15),
//                                           child: Row(
//                                             children: [
//                                               CircleAvatar(
//                                                 backgroundColor: Colors.transparent,
//                                                 backgroundImage: NetworkImage(
//                                                     "${AppAPI.baseUrl}/files?key=${entityInfo!.logo!}"),
//                                                 radius: 20,
//                                               ),
//                                               const SizedBox(
//                                                 width: 15,
//                                               ),
//                                               Text(
//                                                 entityInfo.name!,
//                                                 overflow: TextOverflow.ellipsis,
//                                                 style: getSemiBoldStyle(color: ColorManager.black),
//                                               ),
//                                              const Spacer(),
//                                               const Icon(
//                                                 Icons.arrow_right_rounded,
//                                                 size: 30,
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       );
//                                     });
//                           },
//                         ),
//                       ),
//                     ],
//                   )),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SecondPageRoute extends CupertinoPageRoute {
//   SecondPageRoute({required String entityId})
//       : super(builder: (BuildContext context) =>  SearchEmiratesScreen(entityId: entityId,));

//   // OPTIONAL IF YOU WISH TO HAVE SOME EXTRA ANIMATION WHILE ROUTING
//   // @override
//   // Widget buildPage(BuildContext context, Animation<double> animation,
//   //     Animation<double> secondaryAnimation) {
//   //   return FadeTransition(
//   //       opacity: animation, child:  SearchEmiratesScreen(entityId: ,));
//   // }
// }

// ListView(
// children: [
// InkWell(
// onTap: () {
// Navigator.of(context).push(SecondPageRoute());
// // Navigator.push(context, MaterialPageRoute(builder: (context)=>const SearchEmiratesScreen(), ));
// },
// child: Container(
// padding: EdgeInsets.symmetric(vertical: 10),
// child: Row(
// children: [
// const CircleAvatar(
// backgroundColor: Colors.transparent,
// backgroundImage:
// AssetImage("assets/images/logo.png"),
// radius: 25,
// ),
// SizedBox(
// width: 10,
// ),
// Text(
// "Ajex",
// style: Theme.of(context).textTheme.headlineMedium,
// ),
// Spacer(),
// Icon(
// Icons.arrow_right_rounded,
// size: 30,
// )
// ],
// ),
// ),
// ),
// Container(
// padding: EdgeInsets.symmetric(vertical: 10),
// child: Row(
// children: [
// const CircleAvatar(
// backgroundImage: NetworkImage(
// "https://www.metroplusads.com/wp-content/uploads/2018/04/al-rosta-edi.jpg"),
// radius: 25,
// ),
// SizedBox(
// width: 10,
// ),
// Text(
// "Al Rostamani",
// style: Theme.of(context).textTheme.headlineMedium,
// ),
// Spacer(),
// Icon(
// Icons.arrow_right_rounded,
// size: 30,
// )
// ],
// ),
// ),
// Container(
// padding: EdgeInsets.symmetric(vertical: 10),
// child: Row(
// children: [
// const CircleAvatar(
// backgroundImage:
// AssetImage("assets/images/mercury.jpeg"),
// radius: 25,
// ),
// SizedBox(
// width: 10,
// ),
// Text(
// "Mercury",
// style: Theme.of(context).textTheme.headlineMedium,
// ),
// Spacer(),
// Icon(
// Icons.arrow_right_rounded,
// size: 30,
// )
// ],
// ),
// )
// ],
// ),
