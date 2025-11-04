import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Login/State/Login_state.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
import 'package:lashin/Login/ui/login.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
// import 'package:lashin/Start/ui/start_screen.dart';
import 'package:lashin/ui/start_screen.dart';
// import 'package:lashin/Start_Screen/ui/startPage.dart';
import 'package:sizer/sizer.dart';

class SingUp extends StatefulWidget {
  @override
  State<SingUp> createState() => SingUpLogin();
}

class SingUpLogin extends State<SingUp> {
  TextEditingController emailText = TextEditingController();
  TextEditingController passText = TextEditingController();
  TextEditingController confirmPassText = TextEditingController();
  bool see = false;
  bool protectText = true;
  bool confermProtectText = true;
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
                        'Create an',
                        style: TextStyle(
                            fontSize: 25.sp, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'account',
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
                        controller: emailText,
                        autofocus: true,
                        decoration: InputDecoration(
                            labelText: 'Enter ur Email',
                            labelStyle: TextStyle(
                                color: Color(0xff676767), fontSize: 20),
                            prefixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.person,
                                size: 40,
                                color: Color(0xff676767),
                              ),
                            ),
                            border: InputBorder.none),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 1.h),
                    decoration: BoxDecoration(
                      // color: Color(0xffFAFAFA),
                      color: const Color.fromARGB(255, 231, 230, 230),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Color(0xffA8A8A9),
                          width: 1.5,
                          style: BorderStyle.solid),
                    ),
                    width: 90.w,
                    height: 8.h,
                    alignment: Alignment.center,
                    child: Center(
                      child: TextFormField(
                        obscureText: protectText,
                        controller: passText,
                        decoration: InputDecoration(
                            labelText: 'Password',
                            labelStyle: TextStyle(
                                color: Color(0xff676767), fontSize: 20),
                            prefixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.lock,
                                size: 40,
                                color: Color(0xff676767),
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  protectText = !protectText;
                                });
                              },
                              icon: Icon(
                                protectText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 30,
                                color: Color(0xff676767),
                              ),
                            ),
                            border: InputBorder.none),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    margin: EdgeInsets.only(top: 1.h, bottom: 1.h),
                    decoration: BoxDecoration(
                      // color: Color(0xffFAFAFA),
                      color: const Color.fromARGB(255, 231, 230, 230),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Color(0xffA8A8A9),
                          width: 1.5,
                          style: BorderStyle.solid),
                    ),
                    width: 90.w,
                    height: 8.h,
                    alignment: Alignment.center,
                    child: Center(
                      child: TextFormField(
                        obscureText: confermProtectText,
                        controller: confirmPassText,
                        decoration: InputDecoration(
                            labelText: 'ConfirmPassword',
                            labelStyle: TextStyle(
                                color: Color(0xff676767), fontSize: 20),
                            prefixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.lock,
                                size: 40,
                                color: Color(0xff676767),
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  confermProtectText = !confermProtectText;
                                });
                              },
                              icon: Icon(
                                confermProtectText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                size: 30,
                                color: Color(0xff676767),
                              ),
                            ),
                            border: InputBorder.none),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 1.h),
                  // width: 70.w,
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                          text: TextSpan(
                              text: 'By clicking the ',
                              style: TextStyle(color: Colors.black87),
                              children: [
                            TextSpan(
                                text: "Register",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xffF83758),
                                )),
                            TextSpan(text: 'button, you agree')
                          ])),
                      Text("to the public offer"),
                    ],
                  ),
                ),
                BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthSuccess) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => StartScreen()),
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
                                context.read<AuthCubit>().signUp(emailText.text,
                                    passText.text, confirmPassText.text);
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
                                  'Create Account',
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
                          context.read<AuthCubit>().signUp(emailText.text,
                              passText.text, confirmPassText.text);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(top: 5.h, bottom: 5.h),
                          width: 90.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: Color(0xffF83758),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Create Account',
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
                Container(
                  // alignment: Alignment.center,
                  width: 90.w,
                  height: 14.h,
                  // color: Colors.blue,
                  child: Column(
                    spacing: 20,
                    children: [
                      Text(
                        '- OR Continue with -',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff575757)),
                      ),
                      Row(
                        spacing: 20,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          makeIcon('assets/images/google.png'),
                          makeIcon('assets/images/Apple.png'),
                          makeIcon('assets/images/facebook.png'),
                        ],
                      )
                    ],
                  ),
                ),
                Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Create An Account',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff575757)),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SingIn()),
                        );
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xffF83758),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffF83758)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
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
