import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class IntroPage1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(
              image: AssetImage('assets/images/Fachon.png'),
              width: 80.w,
              height: 35.h,
              fit: BoxFit.cover,
            ),
            Text(
              'Choose Products',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            Container(
              margin: EdgeInsets.only(top: 15),
              width: 90.w,
              child: Text(
                textAlign: TextAlign.center,
                'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xffA8A8A9)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
