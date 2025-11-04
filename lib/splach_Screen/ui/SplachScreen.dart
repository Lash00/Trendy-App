import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lashin/Btns/Btns.dart';
import 'package:lashin/home/ui/home_screen.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
import 'package:lashin/intro_pages/ui/introScreen.dart';
// import 'package:lashin/intro_pages/startPage.dart';
import 'package:sizer/sizer.dart';

class SplachtPage extends StatelessWidget {
  User? user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    Future.delayed(
        Duration(seconds: 3),
        () => {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        user == null ? IntroScreen() : MainBtnNavigation()),
              )
            });
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(
                  image: AssetImage('assets/images/ecoLOGO.png'),
                  width: 25.w,
                  height: 100,
                ),
                Text(
                  'Trendy',
                  style: TextStyle(
                      fontSize: 30.sp,
                      color: Color(0xffF83758),
                      fontWeight: FontWeight.w700),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
