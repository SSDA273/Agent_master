import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/constants.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/core/notifier/entity_selection_notifier/entity_list_notifier.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/extension/string_extension.dart';
import 'package:unitey_agent/screens/home/profile/widgets/profile_tile_widget.dart';

class AgentLogoutScreen extends StatelessWidget {
  const AgentLogoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final agentProfile =
    Provider.of<EntityListNotifier>(context, listen: false);
    return Scaffold(
      body: SizedBox(
        // height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            ClipOval(
              child: Container(
                height: 140,
                width: 140,
                padding: const EdgeInsets.all(2),
                color: Colors.white,
                child: agentProfile.getEntityList!.result!.profileImage!
                    .isEmpty
                    ? SvgPicture.asset(
                  ImageAssets.profile,
                  height: 15.15,
                  width: 11.65,
                )
                    : ClipOval(
                  child: Image.network(
                    "${AppAPI.baseUrl}/files?key=${agentProfile.getEntityList!
                        .result!.profileImage ?? ""}",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            kSizedBox10,
            Text(agentProfile.fullName?.capitalize()??""
              ,
              style: getSemiBoldStyle(
                  color: ColorManager.black,
                  fontSize: FontSize.s20),),
            kSizedBox25,

            ProfileTileWidget(
              icon: ImageAssets.logoutIc,
              text: "Logout",
              onTap: () => logOutAlert(context),
            ),
            kSizedBox71,

            Align(
                alignment: Alignment.bottomRight,
                child: Image.asset(ImageAssets.bg)),

          ],
        ),
      ),
    );
  }
  Future<bool> logOutAlert(BuildContext context) async {
    final CacheService cache = CacheService();
    return await showDialog(
      //show confirm dialogue
      //the return value will be from "Yes" or "No" options
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Text(
          'Signout of your account ?',
          style: getSemiBoldStyle(color: ColorManager.black3,fontSize: FontSize.s16),
        ),
        content: Text(
          'You will loose on your credentials once logged out.',
          style: getRegularStyle(color: ColorManager.grey3,fontSize: FontSize.s14),
        ),
        actions: [
          TextButton(onPressed: ()=> Navigator.of(context).pop(false), child: Text("Cancel",
            style: getSemiBoldStyle(color: ColorManager.primary,fontSize: FontSize.s16),))
          ,  TextButton(onPressed: ()async {
            await cache.deleteCache(key: "aToken");
            Navigator.of(context).pop(true);
            Navigator.pushNamedAndRemoveUntil(
                context, loginRoute, (route) => false);
          }, child: Text("Signout",
            style: getSemiBoldStyle(color: ColorManager.primary,fontSize: FontSize.s16),))
          ,
        ],
      ),
    ) ;
  }
}
