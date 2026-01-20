import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/core/notifier/colors_notifier/colors_notifier.dart';
import 'package:unitey_agent/extension/color_extension.dart';
import 'package:unitey_agent/main.dart';

class ColorManager {
  // {"primary":"#d7857f","secondary":"#415ed2","tertiary":"#7eb3ec"
  // static Color primary = HexColor.fromHex(navigatorKey.currentContext?.read<ColorsNotifier>().getColorsModel?.result?.branding[0].primary??"#AD50BB");
  // static Color primary = HexColor.fromHex(Provider.of<ColorsNotifier>(navigatorKey.currentContext!,listen: false).getColorsModel?.result?.branding[0].primary??"#7B3884");
  static Color primary = HexColor.fromHex("#7B3884");
  static Color primaryDark = HexColor.fromHex("#331535");
  static Color tertiary = HexColor.fromHex("#AD50BB");
  static Color secondary = HexColor.fromHex("#F4B277");
  static Color secondaryDark = HexColor.fromHex("#F69B49");
  static Color quaternary = HexColor.fromHex("#E96BA8");
  static Color red = HexColor.fromHex("#EB5757");
  static Color grey = HexColor.fromHex("#4F4F4F");
  static Color grey1 = HexColor.fromHex("#4F4F4F");
  static Color grey3 = HexColor.fromHex("#828282");
  static Color grey4 = HexColor.fromHex("#BDBDBD");
  static Color grey5 = HexColor.fromHex("#E0E0E0");
  static Color black = HexColor.fromHex("#000000");
  static Color black3 = HexColor.fromHex("#282828");
  static  Color white = HexColor.fromHex("#FFFFFF");
  static  Color backgroundColor = HexColor.fromHex("#F8F9FD");
  static Color filledColor = HexColor.fromHex("#F5F6FA");

  //Mockup Design Colors
  // static Color primary = HexColor.fromHex("#331535");
  static Color darkGrey = HexColor.fromHex("#525252");
  // static Color grey = HexColor.fromHex("#737477");
  static Color splashBg = HexColor.fromHex("#C4C4C4");
  static Color lightGrey = HexColor.fromHex("#9E9E9E");
  static Color primaryOpacity70 = HexColor.fromHex("#B3ED9728");
  // new colors
  static Color darkPrimary = HexColor.fromHex("#d17d11");

  static Color grey2 = HexColor.fromHex("#797979");

  static Color error = HexColor.fromHex("#e61f34");

}
