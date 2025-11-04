import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
// import 'package:lashin/intro_pages/SplachScreen.dart';
import 'package:lashin/intro_pages/ui/introPage1.dart';
import 'package:lashin/intro_pages/ui/introPage2.dart';
import 'package:lashin/intro_pages/ui/introPage3.dart';
// import 'package:lashin/intro_pages/startPage.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../Login/ui/login.dart';

class IntroScreen extends StatefulWidget {
  @override
  State<IntroScreen> createState() => _ScreenState();
}

class _ScreenState extends State<IntroScreen> {
  PageController currentIndex = PageController();
  List<Widget> Pages = [
    IntroPage1(),
    IntroPage2(),
    IntroPage3(),
    // StartPage(),
  ];
  bool pre = false;
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            physics: NeverScrollableScrollPhysics(),
            controller: currentIndex,
            children: Pages,
            onPageChanged: (value) => {
              setState(() {
                pre = value != 0;
                index = value;
              })
            },
          ),
          Container(
            padding: EdgeInsets.all(3.h),
            alignment: Alignment(0, -0.85),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      '${index + 1}',
                      style: TextStyle(color: Colors.black, fontSize: 18),
                    ),
                    Text(
                      ' / 3 ',
                      style: TextStyle(color: Color(0xffA0A0A1), fontSize: 18),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SingIn()),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                        color: Color(0xffF83758),
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment(0, 0.85),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    if (pre) {
                      currentIndex.previousPage(
                          duration: Duration(
                            milliseconds: 500,
                          ),
                          curve: Curves.easeIn);
                    }
                    ;
                  },
                  child: Text(
                    pre ? 'Prev' : '',
                    style: TextStyle(
                        color: Color(0xffC4C4C4),
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                SmoothPageIndicator(
                  controller: currentIndex,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    dotHeight: 15,
                    dotWidth: 15,
                    expansionFactor: 3,
                    activeDotColor: Color(0xff17223B),
                    dotColor: Colors.grey,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    currentIndex.nextPage(
                        duration: Duration(
                          milliseconds: 500,
                        ),
                        curve: Curves.easeIn);
                    if (index == Pages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SingIn()),
                      );
                    }
                  },
                  child: Text(
                    index == 2 ? 'Get Start' : 'Next',
                    style: TextStyle(
                        color: Color(0xffF83758),
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
