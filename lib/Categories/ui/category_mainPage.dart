import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Categories/ui/categoriesPage.dart';
import 'package:lashin/DataBase/ui/FavePage.dart';
import 'package:lashin/DataBase/ui/Shoppingpage.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
import 'package:sizer/sizer.dart';

class CategoryMainpage extends StatelessWidget {
  List iconUrl = [
    'assets/images/beate.png',
    'assets/images/mens.png',
    'assets/images/womens.png',
    'assets/images/jewelery.webp',
    'assets/images/electronics.webp',
    'assets/images/sports.webp',
    'assets/images/Furniture-image-icon.jpeg',
    'assets/images/womens-bags-iconImage.jpeg',
    'assets/images/womens-dresses-iconImage.jpeg',
    'assets/images/mens-shoes-iconImage.jpeg',
    'assets/images/smartphones-iconImage.jpeg',
  ];
  List categories = [
    'fragrances',
    "men's clothing",
    "women's clothing",
    "jewelery",
    "electronics",
    "sports-accessories",
    "Furniture",
    "womens-bags",
    "womens-dresses",
    "mens-shoes",
    "smartphones",
  ];
  List backGroundurl = [
    'assets/images/beautyCategoriesBakcGround.webp',
    'assets/images/mancloth.webp',
    'assets/images/womenClothies.webp',
    'assets/images/background-for-jewelry.webp',
    'assets/images/electronics-background-.webp',
    'assets/images/sportsBackground.webp',
    'assets/images/FurnitureGround.jpeg',
    'assets/images/background-womens-bages.jpeg',
    'assets/images/background-womens-dresses.jpeg',
    'assets/images/shosesbackground.jpeg',
    'assets/images/smartphonesbackground.jpeg'
  ];
  List apiNum = [
    '1',
    '0',
    '0',
    '0',
    '0',
    '1',
    '1',
    '1',
    '1',
    '1',
    '1',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.redAccent,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Color(0xffF83758),
        title: Text(
          'Categories',
          style: GoogleFonts.lobster(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        // surfaceTintColor: Colors.white,
        // backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.only(bottom: 0),
              decoration: BoxDecoration(
                color: Color(0xffF83758),
              ),
              child: Text(
                'menu',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.favorite,
                color: Colors.red,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => FavoritePage()));
              },
              title: Text('Fave'),
            ),
            Divider(
              endIndent: 30.w,
            ),
            ListTile(
              leading: Icon(
                Icons.shopping_cart,
                color: Colors.yellow,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => ShoppingScreen()));
              },
              title: Text('Shopping Page'),
            ),
            Divider(
              endIndent: 30.w,
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Colors.black,
              ),
              onTap: () {
                context.read<AuthCubit>().signOut();
              },
              title: Text('Logn out'),
            ),
          ],
        ),
      ),
      body: ListView.builder(
          itemCount: iconUrl.length,
          itemBuilder: (contex, index) {
            return Container(
              margin: EdgeInsets.all(1.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(4, 4),
                  ),
                ],
              ),
              child: ListTile(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Categoriespage(
                                apiNum: apiNum[index],
                                category: categories[index].toLowerCase(),
                                imagUrl: backGroundurl[index],
                              )));
                },
                leading: CircleAvatar(
                  radius: 3.h,
                  backgroundColor: Colors.black,
                  child: ClipOval(
                    child: Image.asset(iconUrl[index],
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter),
                  ),
                ),
                title: Text(
                  categories[index],
                  style: GoogleFonts.lobster(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffF83758)),
                ),
                subtitle: Text(
                  'Shop now and get special discounts ',
                  style: GoogleFonts.lobster(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(249, 177, 175, 177)),
                ),
                trailing: Icon(
                  Icons.arrow_right,
                  size: 10.w,
                  color: Color(0xffF83758),
                ),
              ),
            );
          }),
    );
  }
}
