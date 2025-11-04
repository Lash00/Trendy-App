import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/state/cart_state.dart';
import 'package:lashin/Cart/ui/cartUiScreen.dart';
// import 'package:lashin/Cart/state/cart_state.dart';
import 'package:lashin/CartModel/product.dart';
import 'package:sizer/sizer.dart';

// class CartSceen extends StatefulWidget {
//   ProductIteam iteam;
//   CartSceen({required this.iteam});
//   @override
//   State<CartSceen> createState() => CartPage(iteam: iteam);
// }

// ignore: must_be_immutable
class CartPage extends StatelessWidget {
  final iteam;
  bool seeborder;
  bool shop = false;
  bool fave = false;
  CartPage({required this.iteam, required this.seeborder});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(1.h),
        margin: EdgeInsets.all(1.h),
        width: 40.w,
        height: 36.2.h,
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(4, 4),
              ),
            ],
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
                color: seeborder ? Colors.black45 : Colors.white,
                width: 0.5.h,
                style: BorderStyle.solid)
            // color: const Color.fromARGB(255, 230, 230, 230),
            ),
        child: GestureDetector(
          onTap: () {
            print('view');
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 2.h, top: 0),
                height: 20.h,
                width: 50.w,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(iteam.imgUrl),
                    alignment: Alignment.center,
                    fit: BoxFit.cover, // تغطية كاملة للصورة
                  ),
                  borderRadius: BorderRadius.circular(25),
                  color: const Color.fromARGB(246, 189, 189, 189),
                  // color: Colors.red
                ),
              ),
              SizedBox(
                width: 1.h,
              ),
              Text(
                iteam.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                width: 1.h,
              ),
              Text(
                iteam.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                width: 1.h,
              ),
              Text(
                '\$ ${iteam.price}',
                maxLines: 2,
                overflow: TextOverflow.clip,
                style: TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.black45),
              ),
              SizedBox(
                width: 1.h,
              ),
              Container(
                child: Row(
                  children: [
                    Row(
                      children: [
                        Image(image: AssetImage('assets/images/star.png')),
                        Image(image: AssetImage('assets/images/star.png')),
                        Image(image: AssetImage('assets/images/star.png')),
                        Image(image: AssetImage('assets/images/star.png')),
                        Image(image: AssetImage('assets/images/star.png')),
                        Image(image: AssetImage('assets/images/emptyStar.png')),
                      ],
                    ),
                    SizedBox(
                      width: 1.h,
                    ),
                    Text(
                      iteam.rate.toString(),
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 1.h,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartPageScreen(
                        id: iteam.id,
                        title: iteam.title,
                        imgUrl: iteam.imgUrl,
                        price: iteam.price,
                        description: iteam.description,
                        rates: iteam.rate,
                        category: iteam.Category,
                      ),
                    ),
                  );
                },
                child: Container(
                  // alignment: Alignment.center,
                  width: 15.w,
                  height: 3.h,
                  decoration: BoxDecoration(
                      color: Color(0xffF83758),
                      borderRadius: BorderRadius.circular(15)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'View',
                        style: GoogleFonts.lobster(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      Icon(
                        Icons.arrow_right,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
