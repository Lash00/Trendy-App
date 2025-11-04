import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Payment/payment.dart';
import 'package:sizer/sizer.dart';

class Checkout extends StatefulWidget {
  @override
  State<Checkout> createState() => Checkoutpage();
}

class Checkoutpage extends State<Checkout> {
  TextEditingController adress = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController payment = TextEditingController();
  TextEditingController paymentPass = TextEditingController();
  String selectedPaymentMethod = "PayPal";

  List<String> paymentMethods = ["PayPal", "Visa", "InstaPay"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.red,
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
      body: ListView(
        padding: EdgeInsets.all(2.w),
        children: [
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 1.h),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 230, 230),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Color(0xffA8A8A9),
                    width: 1.5,
                    style: BorderStyle.solid)),
            width: 90.w,
            height: 8.h,
            alignment: Alignment.center,
            child: Center(
              child: TextField(
                controller: adress,
                autofocus: true,
                decoration: InputDecoration(
                    labelText: 'Enter ur Address',
                    labelStyle:
                        TextStyle(color: Color(0xff676767), fontSize: 20.sp),
                    prefixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.location_city,
                        size: 40,
                        color: Color(0xff676767),
                      ),
                    ),
                    border: InputBorder.none),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 1.h),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 230, 230),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Color(0xffA8A8A9),
                    width: 1.5,
                    style: BorderStyle.solid)),
            width: 90.w,
            height: 8.h,
            alignment: Alignment.center,
            child: Center(
              child: TextField(
                keyboardType: TextInputType.number,
                controller: phone,
                autofocus: true,
                decoration: InputDecoration(
                    labelText: 'Enter ur Number',
                    labelStyle:
                        TextStyle(color: Color(0xff676767), fontSize: 20.sp),
                    prefixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.phone,
                        size: 40,
                        color: Color(0xff676767),
                      ),
                    ),
                    border: InputBorder.none),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 1.h),
            child: DropdownButtonFormField<String>(
              value: selectedPaymentMethod,
              hint: Text("Select Payment Method"),
              items: paymentMethods.map((String method) {
                return DropdownMenuItem<String>(
                  value: method,
                  child: Text(method),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedPaymentMethod = newValue!;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 1.h),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 230, 230),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Color(0xffA8A8A9),
                    width: 1.5,
                    style: BorderStyle.solid)),
            width: 90.w,
            height: 8.h,
            alignment: Alignment.center,
            child: Center(
              child: TextField(
                keyboardType: TextInputType.number,
                controller: payment,
                autofocus: true,
                decoration: InputDecoration(
                    labelText:
                        'Enter ur ${selectedPaymentMethod} Account Number',
                    labelStyle:
                        TextStyle(color: Color(0xff676767), fontSize: 16.sp),
                    prefixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.payment,
                        size: 40,
                        color: Color(0xff676767),
                      ),
                    ),
                    border: InputBorder.none),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 1.h),
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 230, 230),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: Color(0xffA8A8A9),
                    width: 1.5,
                    style: BorderStyle.solid)),
            width: 90.w,
            height: 8.h,
            alignment: Alignment.center,
            child: Center(
              child: TextField(
                obscureText: true,
                keyboardType: TextInputType.number,
                controller: paymentPass,
                autofocus: true,
                decoration: InputDecoration(
                    labelText: 'Enter ur ${selectedPaymentMethod} Account Pass',
                    labelStyle:
                        TextStyle(color: Color(0xff676767), fontSize: 16.sp),
                    prefixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.password_sharp,
                        size: 40,
                        color: Color(0xff676767),
                      ),
                    ),
                    border: InputBorder.none),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (adress.text != '' &&
              phone.text != '' &&
              payment.text != '' &&
              paymentPass.text != '') {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => PaymentPage(
                        address: adress.text,
                        phoneNumber: phone.text,
                      )),
            );
          } else {
            Fluttertoast.showToast(
              msg: "Please enter data first",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.white,
              textColor: Colors.black,
              timeInSecForIosWeb: 3,
              fontSize: 16.sp,
            );
          }
        },
        backgroundColor: Color(0xffF83758),
        child: Icon(Icons.check, size: 30, color: Colors.white),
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
            'Check Out',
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
