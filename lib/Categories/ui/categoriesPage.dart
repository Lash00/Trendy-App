import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';
import 'package:lashin/CartModel/product.dart';
import 'package:lashin/Categories/cubit/cubit.dart';
import 'package:lashin/Categories/logic/categApi.dart';
import 'package:lashin/Categories/state/state.dart';
import 'package:sizer/sizer.dart';

class Categoriespage extends StatelessWidget {
  final String category;
  final String apiNum;
  final String imagUrl;
  Categoriespage(
      {required this.category, required this.apiNum, required this.imagUrl});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit(
          apiService: CategoriesApi(), category: category, apiNum: apiNum)
        ..feachCategoriesdata(),
      child: Scaffold(
        // backgroundColor: const Color.fromARGB(255, 238, 236, 236),
        // backgroundColor: Colors.amber,
        body: Column(
          children: [
            Stack(
              children: [
                Positioned(
                  // top: -20.h,
                  child: Container(
                    width: 100.w,
                    height: 30.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      image: DecorationImage(
                        image: AssetImage(imagUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 20,
                  child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back,
                          color: Colors.white, size: 30)),
                ),
                Positioned(
                  top: 10.h,
                  left: 7.w,
                  child: Text(
                    category,
                    style: GoogleFonts.lobster(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffF83758)),
                  ),
                ),
                Positioned(
                  top: 14.h,
                  left: 3.w,
                  child: Container(
                    width: 54.w,
                    child: Column(
                      children: [
                        Text(
                          "Shop now with high quality, amazing prices and discounts of up to 50%",
                          style: GoogleFonts.lobster(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        Row(
                          children: [
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                            Image(image: AssetImage('assets/images/star.png')),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Expanded(child: BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
              if (state is CategoryLodingState) {
                return Center(child: CircularProgressIndicator());
              } else if (state is CategoryLodedState) {
                return SingleChildScrollView(
                  child: StaggeredGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    children: List.generate(state.iteam.length, (index) {
                      double itemHeight =
                          index % 4 == 0 || index % 4 == 3 ? 42.h : 44.5.h;
                      return Container(
                        height: itemHeight,
                        child: CartPage(
                            iteam: state.iteam[index], seeborder: true),
                      );
                    }),
                  ),
                );
              }
              return Center(
                child: Text("$category , Loding......"),
              );
            }))
          ],
        ),
      ),
    );
  }
}
