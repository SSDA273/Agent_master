
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/asset_manager.dart';
import 'package:unitey_agent/core/notifier/change_language_notifier.dart';
import 'package:unitey_agent/core/services/cache_services.dart';

import 'package:lottie/lottie.dart';

import '../../core/notifier/colors_notifier/colors_notifier.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _asyncMethod();
    // });
    Timer(const Duration(milliseconds: 2000), () => checkCredential(context));
    super.initState();
  }
  // _asyncMethod() async {
  //   await Provider.of<ColorsNotifier>(context,listen: false).getColors(context: context);
  // }

  void checkCredential(BuildContext context) async {
    final CacheService cacheService = CacheService();
    // Navigator.of(context).pushAndRemoveUntil(
    //     MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
    //     (route) => false);
    // Todo: Uncomment whenever colors added in the backend

    final token = await cacheService.readCache(key: "aToken");
    final language = await cacheService.readCache(key: "language");
    final onBoarded = await cacheService.readCache(key: "onBoarded");
    final firstName = await cacheService.readCache(key: "firstName");

    if (token != null && onBoarded != null && language != null) {
      context.read<ChangeLanguageNotifier>().changeLocale(language);
      bool hasExpired = JwtDecoder.isExpired(token);
      print("is Token Expired? $hasExpired");
      if (hasExpired) {
        Navigator.pushNamedAndRemoveUntil(
            context, loginRoute, (route) => false);
      } else {
        context.read<ChangeLanguageNotifier>().changeLocale(language);
        Navigator.pushNamedAndRemoveUntil(
            context, mainRoute, (route) => false);
        //Todo: change whenever pin screen complete
        // Navigator.pushNamedAndRemoveUntil(context, pinRoute, (route) => false,
        //     arguments: firstName);
      }
    } else if (onBoarded != null && language != null) {
      Navigator.pushNamedAndRemoveUntil(context, loginRoute, (route) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(
          context, languageRoute, (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Image.asset(ImageAssets.mercury,
          height: 120,),),
      // backgroundColor: ColorManager.primary,
//       body:  Lottie.asset(ImageAssets.splash,
//       fit: BoxFit.fill,
//       onLoaded: (composition){
//         animationController.addStatusListener((status) {
//           if(status == AnimationStatus.completed){
//
// checkCredential(context);
//           }
//         });
//         animationController.forward();
//         // ..duration = composition.duration
//
//       },
//       height: MediaQuery.of(context).size.height,
//       width: MediaQuery.of(context).size.width),
//       body: SizedBox(
//         height: MediaQuery.of(context).size.height,
//         width: MediaQuery.of(context).size.width,
//         child: Image.asset(
//           "assets/images/splash.gif",
//           fit: BoxFit.cover,
//         ),
//       ),
    );
  }
}





// class SplashScreen extends HookWidget {
//   const SplashScreen({Key? key}) : super(key: key);
//   @override
//   void initState() {
//     Timer(const Duration(milliseconds: 7000), () => checkCredential());
//     super.initState();
//   }
//
//
//   void checkCredential(BuildContext context) async {
//     final CacheService cacheService = CacheService();
//     // Navigator.of(context).pushAndRemoveUntil(
//     //     MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
//     //     (route) => false);
//     // Todo: Uncomment whenever colors added in the backend
//     // await Provider.of<ColorsNotifier>(context,listen: false).getColors(context: context);
//
//     final token = await cacheService.readCache(key: "token");
//     final language = await cacheService.readCache(key: "language");
//     final onBoarded = await cacheService.readCache(key: "onBoarded");
//     final firstName = await cacheService.readCache(key: "firstName");
//
//     if (token != null && onBoarded != null && language != null) {
//       context.read<ChangeLanguageNotifier>().changeLocale(language);
//       bool hasExpired = JwtDecoder.isExpired(token);
//       print("is Token Expired? $hasExpired");
//       if (hasExpired) {
//         Navigator.pushNamedAndRemoveUntil(
//             context, loginRoute, (route) => false);
//       } else {
//         context.read<ChangeLanguageNotifier>().changeLocale(language);
//         // Navigator.pushNamedAndRemoveUntil(
//         //     context, loginRoute, (route) => false);
//         //Todo: change whenever pin screen complete
//         Navigator.pushNamedAndRemoveUntil(context, pinRoute, (route) => false,
//             arguments: firstName);
//       }
//     } else if (onBoarded != null && language != null) {
//       Navigator.pushNamedAndRemoveUntil(context, loginRoute, (route) => false);
//     } else {
//       Navigator.pushNamedAndRemoveUntil(
//           context, languageRoute, (route) => false);
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final animationController = useAnimationController(duration: const Duration(seconds: 3));
//     return Scaffold(
//       // backgroundColor: const Color(0xFF331535),
//       body:  Lottie.asset(ImageAssets.splash,
//           fit: BoxFit.fill,
//           onLoaded: (composition){
//             animationController.addStatusListener((status) {
//               if(status == AnimationStatus.completed){
//
//                 checkCredential(context);
//               }
//             });
//             animationController.forward();
//             // ..duration = composition.duration
//
//           },
//           height: MediaQuery.of(context).size.height,
//           width: MediaQuery.of(context).size.width),
//       // body: Center(
//       //   child: Image.asset(
//       //     "assets/images/jaber.png",
//       //     height: 40,
//       //   ),
//       // ),
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({Key? key}) : super(key: key);
//
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   // video controller
//   late VideoPlayerController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = VideoPlayerController.asset(
//       'assets/nike_animation.mp4',
//     )
//       ..initialize().then((_) {
//         setState(() {});
//       })
//       ..setVolume(0.0);
//
//     _playVideo();
//   }
//
//   void _playVideo() async {
//     // playing video
//     _controller.play();
//
//     //add delay till video is complite
//     await Future.delayed(const Duration(seconds: 4));
//
//     // navigating to home screen
//     Navigator.pushNamed(context, '/');
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: _controller.value.isInitialized
//             ? AspectRatio(
//           aspectRatio: _controller.value.aspectRatio,
//           child: VideoPlayer(
//             _controller,
//           ),
//         )
//             : Container(),
//       ),
//     );
//   }
// }
