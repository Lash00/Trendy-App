import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Categories/ui/category_mainPage.dart';
import 'package:lashin/Login/ui/login.dart';
import 'package:lashin/home/ui/home_screen.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
import 'package:lashin/Login/State/Login_state.dart';

class MainBtnNavigation extends StatefulWidget {
  @override
  State<MainBtnNavigation> createState() => Btns();
}

class Btns extends State<MainBtnNavigation> {
  List pages = [HomeScreen(), ProductSdreenDart(), CategoryMainpage()];
  int CurrantPage = 0;

  void changepage(int index) {
    setState(() {
      CurrantPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthInitial) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SingIn()),
          );
        }
      },
      child: Scaffold(
        body: pages[CurrantPage],
        bottomNavigationBar: ConvexAppBar(
          style: TabStyle.react,
          backgroundColor: Color(0xffF83758),
          items: [
            TabItem(icon: Icons.home, title: 'Home'),
            TabItem(icon: Icons.search, title: 'Search'),
            TabItem(icon: Icons.category, title: 'Categories'),
          ],
          initialActiveIndex: 0,
          onTap: (index) => changepage(index),
        ),
      ),
    );
  }
}
