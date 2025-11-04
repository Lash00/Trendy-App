import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Btns/Btns.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

class PaymentSuccessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animations/Animation - 1740853639918.json',
              width: 150,
              height: 150,
              repeat: true,
            ),
            SizedBox(height: 20),
            Text(
              'Payment done successfully.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ShoppingCubit>().clearShoppingCart();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MainBtnNavigation()),
          );
        },
        backgroundColor: Color(0xffF83758),
        child: Icon(Icons.home, size: 30, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Color(0xffF83758),
        child: Container(
          alignment: Alignment(0, 3),
          height: 7.h,
          child: Text(
            'Return Home Page',
            style: GoogleFonts.lobster(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
