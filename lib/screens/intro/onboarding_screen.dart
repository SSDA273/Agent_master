import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unitey_agent/constant/app_routes.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/core/services/cache_services.dart';
import 'package:unitey_agent/generated/l10n.dart';
import '../../constant/asset_manager.dart';
import 'package:lottie/lottie.dart';
import '../../constant/constants.dart';
import '../../constant/style_manager.dart';
import '../../constant/values_manger.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final int _numPages = 3;
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  List<Widget> _buildPageIndicator(Color activeColor,Color inActiveColor) {
    List<Widget> list = [];
    for (int i = 0; i < _numPages; i++) {
      list.add(i == _currentPage ? _indicator(true, activeColor,inActiveColor) : _indicator(false,activeColor,inActiveColor));
    }
    return list;
  }

  Widget _indicator(bool isActive,Color activeColor,Color inActiveColor,) {
    return Container(
      // duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      height: 6,
      width: isActive ? 24 : 6,
      decoration: BoxDecoration(
          color: isActive ? activeColor :inActiveColor,
          shape: isActive ? BoxShape.rectangle : BoxShape.circle,
          borderRadius: isActive ? BorderRadius.circular(10) : null),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Column(
          children: <Widget>[
            SizedBox(
              height: MediaQuery.of(context).size.height / 1.19,
              child: PageView(
                physics: const ClampingScrollPhysics(),
                controller: _pageController,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: <Widget>[
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.only( bottom: 58),
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xfff4b277),
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30)),
                        ),
                        // alignment: Alignment.bottomCenter,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Lottie.asset(ImageAssets.onBoardingLottie1,
                              fit: BoxFit.contain,
                              height:300.h,),
                            // Lottie.asset(ImageAssets.onBoardingLottie1),
                            kSizedBox35,
                            SizedBox(
                              width: 300.w,
                              child: Text(
                                S.of(context).onboarding1,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge!
                                    .copyWith(
                                    color: ColorManager.white
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 40,
                        left: 10,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.white10,
                            child: Icon(
                              Icons.arrow_back,
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.only(bottom: 58),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xff7b3884),
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30)),
                        ),
                        // alignment: Alignment.bottomCenter,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Lottie.asset(ImageAssets.onBoardingLottie2,
                              fit: BoxFit.contain,
                            height:300.h, ),
                            // Lottie.asset(ImageAssets.onBoardingLottie2),
                            kSizedBox35,
                            SizedBox(
                              width: 300.w,
                              child: Text(
                                S.of(context).onboarding2,
                                // "Scan and receive\nmoney",
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge!
                                    .copyWith(
                                    color: ColorManager.white
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 40,
                        left: 10,
                        child: InkWell(
                            onTap: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.ease,
                              );
                            },
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white10,
                              child: Icon(
                                Icons.arrow_back,
                                color: ColorManager.white,
                              ),
                            )),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.only( bottom: 28),
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xffd75393),
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30)),
                        ),
                        // alignment: Alignment.bottomCenter,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Lottie.asset(ImageAssets.onBoardingLottie3,
                              fit: BoxFit.contain,
                              height:300.h, ),
                            kSizedBox24,
                            SizedBox(
                              width: 300.w,
                              child: Text(
                                S.of(context).onboarding3,
                                // "Scan and receive\nmoney",
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge!
                                    .copyWith(
                                    color: ColorManager.white
                                ),
                              ),
                            ),
                            kSizedBox24,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: _buildPageIndicator(ColorManager.white,ColorManager.white),
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        top: 40,
                        left: 10,
                        child: InkWell(
                            onTap: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.ease,
                              );
                            },
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.white10,
                              child: Icon(
                                Icons.arrow_back,
                                color: ColorManager.white,
                              ),
                            )),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  vertical: 25.0,
                  horizontal: _currentPage != _numPages - 1 ? 31 : 55.w),
              child: Row(
                mainAxisAlignment: _currentPage != _numPages - 1
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.spaceEvenly,
                children: [
                  _currentPage != _numPages - 1
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: _buildPageIndicator(ColorManager.primary,ColorManager.grey4),
                        )
                      : const SizedBox(),
                  _currentPage != _numPages - 1
                      ? InkWell(
                          onTap: () async {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.ease,
                            );
                          },
                          child: CircleAvatar(
                            radius: 21,
                            backgroundColor: ColorManager.grey5,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: ColorManager.white,
                              child: Icon(
                                Icons.arrow_forward,
                                color: ColorManager.primary,
                              ),
                            ),
                          ),
                        )
                      : GestureDetector(
                        onTap: ()=> Navigator.pushNamed(context, loginRoute,),
                        child: Container(
                          height: 46.h,
                          width: MediaQuery.of(context).size.width/2,
                          padding: const EdgeInsets.only(
                              left: AppPadding.p34, right: AppPadding.p8, top: 5, bottom: 6),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF7B3884),
                                Color(0xffC34BD4),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(80),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(S.of(context).signIn,
                                  style: getSemiBoldStyle(
                                      color: ColorManager.white, fontSize: FontSize.s16)),
                              Container(
                                  height: 33,
                                  width: 33,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromRGBO(255, 255, 255, 0.5),
                                          Color.fromRGBO(255, 255, 255, 0),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )),
                                  child: Icon(
                                    Icons.arrow_forward,
                                    size: 20,
                                    color: ColorManager.white,
                                  ))
                            ],
                          ),
                        ),
                      )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
