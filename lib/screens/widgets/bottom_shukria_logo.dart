import 'package:flutter/material.dart';

import '../../constant/asset_manager.dart';

class BottomShukriaLogoWidget extends StatelessWidget {
  const BottomShukriaLogoWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
        bottom: 0,
        right: 0,
        child: Image.asset(
          ImageAssets.bg,
        ));
  }
}
