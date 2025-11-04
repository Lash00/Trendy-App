import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:sizer/sizer.dart';
import 'package:lashin/success/paymentSuccess.dart';

class PaymentPage extends StatefulWidget {
  String address;
  String phoneNumber;
  PaymentPage({required this.address, required this.phoneNumber});
  @override
  State<StatefulWidget> createState() => PaymentMainPage();
}

class PaymentMainPage extends State<PaymentPage> {
  int items = 0;
  double price = 0.0;
  @override
  void initState() {
    super.initState();
    fetchItemsCount();
    fetchprice();
  }

  void fetchItemsCount() async {
    int count = await context.read<ShoppingCubit>().getTotalItems();
    setState(() {
      items = count;
    });
  }

  void fetchprice() async {
    double count = await context.read<ShoppingCubit>().getTotalPrice();
    setState(() {
      price = count;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Check Out',
          style: GoogleFonts.lobster(
              color: Colors.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Color(0xffF83758),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(2.h),
              alignment: Alignment.centerLeft,
              width: 90.w,
              height: 42.h,
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: Offset(4, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      style: BorderStyle.solid, color: Color(0xffF83758))),
              // color: Colors.red,
              child: Column(
                spacing: 1.h,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ur Address: ${widget.address}',
                    style: GoogleFonts.cairo(
                        color: Color.fromARGB(255, 155, 155, 155),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text(
                    'Ur phone Number: ${widget.phoneNumber}',
                    style: GoogleFonts.cairo(
                        color: Color.fromARGB(255, 155, 155, 155),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text(
                    'Ur Items Numbers: ${items}',
                    style: GoogleFonts.cairo(
                        color: Color.fromARGB(255, 155, 155, 155),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  Text(
                    'Ur Total Price: ${price.toStringAsFixed(2)}',
                    style: GoogleFonts.cairo(
                        color: Color.fromARGB(255, 155, 155, 155),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Divider(),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PaymentSuccessPage()),
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      // margin: EdgeInsets.only(top: 2.h),
                      width: 80.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: Color(0xffF83758),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Pay Now ',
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
          ],
        ),
      ),
    );
  }
}
