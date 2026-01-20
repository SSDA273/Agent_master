import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:unitey_agent/constant/style_manager.dart';

class TabBarMaterialWidget extends StatefulWidget {
  final int index;
  final ValueChanged<int> onChangedTab;

  const TabBarMaterialWidget({
    required this.index,
    required this.onChangedTab,
    Key? key,
  }) : super(key: key);

  @override
  _TabBarMaterialWidgetState createState() => _TabBarMaterialWidgetState();
}

class _TabBarMaterialWidgetState extends State<TabBarMaterialWidget> {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buildTabItem(
            index: 0,
            text: "    Home    ",
            icon:ImageAssets.filledBottomHome,
            unSelectedIcon:ImageAssets.bottomHome,
          ),
          buildTabItem(
            index: 1,
            text: "Logout",
            icon:ImageAssets.logoutHomeIc,
            unSelectedIcon:ImageAssets.logoutHomeIc,
          ),
          // buildTabItem(
          //   index: 2,
          //   text: "Send Money",
          //   icon:ImageAssets.filledBottomSend,
          //     unSelectedIcon:ImageAssets.bottomSend,
          // ),
        ],
      ),
    );
  }

  Widget buildTabItem({
    required int index,
    required String text,
    required String icon,
    required String unSelectedIcon,
  }) {
    final isSelected = index == widget.index;

    return GestureDetector(
      onTap: () => widget.onChangedTab(index),
      child: SizedBox(
        height: 76,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              isSelected?icon:unSelectedIcon,
              height: 32,
              width:  32,
            ),
            Text(text,
            style: getRegularStyle(
                color: isSelected?ColorManager.primary:ColorManager.grey2))
          ],
        ),
      ),
    );
  }
}
