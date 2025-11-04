// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lashin/Btns/Btns.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
import 'package:lashin/home/ui/home_screen.dart';
// import 'package:lashin/intro_pages/ui/introScreen.dart';
// import 'package:lashin/intro_pages/startPage.dart';
import 'package:sizer/sizer.dart';

class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
            child: Stack(
          children: [
            Image(
              image: AssetImage(
                'assets/images/getStart.png',
              ),
              width: 100.w,
              height: 100.h,
              fit: BoxFit.fill,
            ),
            Positioned(
              // left: 40.w,
              top: 67.h,
              child: Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(120, 0, 0, 0),
                      spreadRadius: 10,
                      blurRadius: 20,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'You want',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 34),
                    ),
                    Text(
                      'Authentic, here',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 34),
                    ),
                    Text(
                      'you go!',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 34),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 1.h),
                      child: Text(
                        'Find it here, buy it now!  ',
                        style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: Color.fromARGB(255, 187, 186, 186),
                            fontSize: 16),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MainBtnNavigation()),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(top: 2.h),
                        width: 80.w,
                        height: 8.h,
                        decoration: BoxDecoration(
                          color: Color(0xffF83758),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        )),
      ),
    );
  }
}
