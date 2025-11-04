import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lashin/Login/State/Login_state.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
// import 'package:lashin/Login/ui/Sing_up.dart';
// import 'package:lashin/Products/ui/product_sdreen_dart.dart';
// import 'package:lashin/Start_Screen/ui/startPage.dart';
import 'package:sizer/sizer.dart';

class ForgetPass extends StatefulWidget {
  @override
  State<ForgetPass> createState() => GetThePassNewMessage();
}

class GetThePassNewMessage extends State<ForgetPass> {
  TextEditingController forgetPass = TextEditingController();
  bool see = false;
  bool protectText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 5.h, right: 3.h, left: 3.h, bottom: 2.h),
        child: ListView(
          shrinkWrap: true,
          children: [
            Column(
              children: [
                Container(
                  width: 90.w,
                  height: 15.h,
                  // color: Colors.red,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Forgot',
                        style: TextStyle(
                            fontSize: 25.sp, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'password?',
                        style: TextStyle(
                            fontSize: 25.sp, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Container(
                    margin: EdgeInsets.only(top: 2.h, bottom: 3.h),
                    decoration: BoxDecoration(
                        // color: Color(0xffFAFAFA),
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
                        controller: forgetPass,
                        autofocus: true,
                        decoration: InputDecoration(
                            labelText: 'Enter your email address',
                            labelStyle: TextStyle(
                                color: Color(0xff676767), fontSize: 20),
                            prefixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.email,
                                size: 40,
                                color: Color(0xff676767),
                              ),
                            ),
                            border: InputBorder.none),
                      ),
                    ),
                  ),
                ),
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '*',
                            style: TextStyle(color: Color(0xffF83758)),
                          ),
                          Text('We will send you a message to set or reset'),
                        ],
                      ),
                      Text(' your new password'),
                    ],
                  ),
                ),
                BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthPasswordResetSuccess) {
                      Fluttertoast.showToast(
                        msg: "message submit succissfuly",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.white,
                        textColor: Colors.black,
                        timeInSecForIosWeb: 3,
                        fontSize: 16,
                      );
                    }
                  },
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 5.h, bottom: 10.h),
                          width: 90.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      } else if (state is AuthFailure) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context
                                    .read<AuthCubit>()
                                    .resetPassword(forgetPass.text);
                              },
                              child: Container(
                                alignment: Alignment.center,
                                margin: EdgeInsets.only(top: 5.h, bottom: 2.h),
                                width: 90.w,
                                height: 8.h,
                                decoration: BoxDecoration(
                                  color: Color(0xffF83758),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Submit',
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                            Text(
                              state.error,
                              style: TextStyle(color: Colors.red, fontSize: 16),
                            ),
                          ],
                        );
                      }

                      return GestureDetector(
                        onTap: () {
                          context
                              .read<AuthCubit>()
                              .resetPassword(forgetPass.text);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 5.h, bottom: 10.h),
                          width: 90.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: Color(0xffF83758),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Submit',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Icon(Icons.keyboard_arrow_left),
        tooltip: 'step back',
        backgroundColor: Color(0xffF83758),
        foregroundColor: Colors.white,
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        heroTag: 'uniqueTag',
      ),
    );
  }
}

Widget makeIcon(var url) {
  double rad = 10.h;
  return Container(
    padding: EdgeInsets.all(3),
    alignment: Alignment.center,
    width: 16.w,
    height: 7.h,
    decoration: BoxDecoration(
      border: Border.all(
          width: 2, style: BorderStyle.solid, color: Color(0xffF83758)),
      borderRadius: BorderRadius.circular(rad / 2),
    ),
    child: IconButton(onPressed: () {}, icon: Image(image: AssetImage(url))),
  );
}
