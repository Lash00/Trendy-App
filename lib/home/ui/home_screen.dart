import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';
import 'package:lashin/Categories/ui/categoriesPage.dart';
import 'package:lashin/DataBase/ui/FavePage.dart';
import 'package:lashin/DataBase/ui/Shoppingpage.dart';
import 'package:lashin/Login/State/Login_state.dart';
import 'package:lashin/Login/logic/Autho_cubit.dart';
import 'package:lashin/Login/ui/login.dart';
import 'package:lashin/searchProducts/cubit/ProductIteamLoding_cubit.dart';
import 'package:lashin/searchProducts/ui/product_sdreen_dart.dart';
import 'package:lashin/home/cubit/cubit.dart';
import 'package:lashin/home/state/state.dart';
import 'package:lashin/home/ui/test.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController Index = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 238, 236, 236),
      // backgroundColor: const Color.fromARGB(255, 228, 228, 228),
      key: scaffoldKey,
      drawer: Drawer(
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
                    fontSize: 24,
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
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 5.h, left: 2.h, right: 2.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      scaffoldKey.currentState?.openDrawer();
                    },
                    icon: Icon(Icons.menu)),
                Row(
                  children: [
                    Image(
                      image: AssetImage('assets/images/ecoLOGO.png'),
                      width: 10.w,
                      height: 5.h,
                      fit: BoxFit.fill,
                    ),
                    Text(
                      'Trendy',
                      style: TextStyle(
                          fontSize: 20.sp,
                          color: Color(0xff4392F9),
                          fontWeight: FontWeight.w500),
                    )
                  ],
                ),
                CircleAvatar(
                  radius: 3.h,
                  backgroundColor: Colors.black,
                  child: ClipOval(
                    child: Image.asset('assets/images/profail.png',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 2.h, bottom: 2.h),
            width: 90.w,
            height: 7.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ProductSdreenDart()));
                },
                child: TextField(
                  enabled: false,
                  /*  onChanged: 
                    (query) =>
                        context.read<ProductCubit>().filter(query),*/
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      labelText: 'Search any Product..',
                      border: InputBorder.none,
                      suffixIcon: Icon(Icons.mic)),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(2.h),
              children: [
                Container(
                  // margin: EdgeInsets.only(top: 2.h),
                  padding: const EdgeInsets.all(8.0),
                  width: 90.w,
                  child: Text(
                    'All Categories',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  alignment: Alignment.centerLeft,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 2.h),
                  width: 90.w,
                  height: 13.h,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25)),
                  child: ListView(
                    // padding: EdgeInsets.all(2.h),
                    scrollDirection: Axis.horizontal,
                    children: [
                      categories(
                          imageUrl: 'assets/images/beate.png',
                          category: 'fragrances',
                          imagUrlBackground:
                              'assets/images/beautyCategoriesBakcGround.webp',
                          context: context,
                          apiNum: '1'),
                      categories(
                          imageUrl: 'assets/images/mens.png',
                          category: "men's clothing",
                          imagUrlBackground: 'assets/images/mancloth.webp',
                          context: context,
                          apiNum: '0'),
                      categories(
                          imageUrl: 'assets/images/womens.png',
                          category: "women's clothing",
                          imagUrlBackground: 'assets/images/womenClothies.webp',
                          context: context,
                          apiNum: '0'),
                      categories(
                          imageUrl: 'assets/images/jewelery.webp',
                          category: "jewelery",
                          imagUrlBackground:
                              'assets/images/background-for-jewelry.webp',
                          context: context,
                          apiNum: '0'),
                      categories(
                          imageUrl: 'assets/images/electronics.webp',
                          category: "electronics",
                          imagUrlBackground:
                              'assets/images/electronics-background-.webp',
                          context: context,
                          apiNum: '0'),
                      categories(
                          imageUrl: 'assets/images/sports.webp',
                          category: "sports-accessories",
                          imagUrlBackground:
                              'assets/images/sportsBackground.webp',
                          context: context,
                          apiNum: '1'),
                      // categories('assets/images/fashon.png', 'Fashion'),
                      // categories('assets/images/kids.png', 'Kids'),
                      // categories('assets/images/mens.png', 'Mens'),
                      // categories('assets/images/womens.png', 'Womens'),
                    ],
                  ),
                ),
                Container(
                  // margin: EdgeInsets.only(top: 2.h),
                  width: 80.w,
                  height: 25.h,
                  decoration: BoxDecoration(
                      // color: Colors.blue,
                      borderRadius: BorderRadius.circular(50)),
                  child: Column(
                    children: [
                      Expanded(
                        child: PageView(
                          controller: Index,
                          children: [
                            // Test(co: Colors.black),
                            // Test(co: Colors.blue),
                            // Test(co: Colors.red),
                            Container(
                              width: 90.h,
                              height: 22.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: Colors.red,
                              ),
                              child: Stack(
                                children: [
                                  Image(
                                    image: AssetImage(
                                        'assets/images/imageslider1.png'),
                                    fit: BoxFit.fill,
                                    width: 93.w,
                                    height: 25.h,
                                  ),
                                  Positioned(
                                    top: 5.h,
                                    left: 10.w,
                                    child: Column(
                                      spacing: 5,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '50-40% OFF',
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white),
                                        ),
                                        Text(
                                          'Now in (product) ',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white),
                                        ),
                                        Text(
                                          'All colours',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        ProductSdreenDart()));
                                          },
                                          child: Container(
                                            margin: EdgeInsets.only(top: 1.h),
                                            width: 35.w,
                                            padding: EdgeInsets.all(3.w),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 2,
                                                    style: BorderStyle.solid,
                                                    color: Colors.white),
                                                borderRadius:
                                                    BorderRadius.circular(15)),
                                            alignment: Alignment.center,
                                            child: Row(
                                              spacing: 10,
                                              children: [
                                                Text(
                                                  'Shop Now',
                                                  style: TextStyle(
                                                      color: Colors.white),
                                                ),
                                                Icon(
                                                  Icons.arrow_right_alt,
                                                  color: Colors.white,
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 90.h,
                              height: 22.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.blue),
                              child: Stack(
                                children: [
                                  Image(
                                    image: AssetImage(
                                        'assets/images/imagslider2.webp'),
                                    fit: BoxFit.fill,
                                    width: 93.w,
                                    height: 25.h,
                                  ),
                                  Positioned(
                                    top: 2.h,
                                    left: 2.w,
                                    child: Column(
                                      spacing: 5,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Amazing offers!',
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white),
                                        ),
                                        Text(
                                          'Get ready to shop happily! ',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 90.h,
                              height: 22.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.blue),
                              child: Stack(
                                children: [
                                  Image(
                                    image: AssetImage(
                                        'assets/images/imageaForSlider3.jpg'),
                                    fit: BoxFit.fill,
                                    width: 93.w,
                                    height: 25.h,
                                  ),
                                  Positioned(
                                    top: 2.h,
                                    left: 35.w,
                                    child: Column(
                                      spacing: 5,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Dont miss the chance!',
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white),
                                        ),
                                        Text(
                                          'Because you deserve the best!',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.white),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        ProductSdreenDart()));
                                          },
                                          child: Container(
                                            margin: EdgeInsets.only(top: 1.h),
                                            width: 35.w,
                                            padding: EdgeInsets.all(3.w),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 2,
                                                    style: BorderStyle.solid,
                                                    color: Colors.white),
                                                borderRadius:
                                                    BorderRadius.circular(15)),
                                            alignment: Alignment.center,
                                            child: Row(
                                              spacing: 10,
                                              children: [
                                                Text(
                                                  'Shop Now',
                                                  style: TextStyle(
                                                      color: Colors.white),
                                                ),
                                                Icon(
                                                  Icons.arrow_right_alt,
                                                  color: Colors.white,
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 1.h),
                      SmoothPageIndicator(
                        controller: Index,
                        count: 3,
                        effect: ExpandingDotsEffect(
                          dotHeight: 10,
                          dotWidth: 15,
                          expansionFactor: 3,
                          activeDotColor: Color(0xff17223B),
                          dotColor: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  padding: EdgeInsets.all(3.w),
                  width: 90.w,
                  height: 12.h,
                  decoration: BoxDecoration(
                      color: Color(0xff4392F9),
                      borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Deal of the Day',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Row(
                            spacing: 5,
                            children: [
                              Icon(Icons.punch_clock, color: Colors.white),
                              Text(
                                '22h 55m 20s remaining ',
                                style: TextStyle(color: Colors.white),
                              )
                            ],
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Categoriespage(
                                        apiNum: '1',
                                        category: "tops",
                                        imagUrl:
                                            'assets/images/topsbackground2.jpg',
                                      )));
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 1.h),
                          // width: 30.w,
                          height: 5.h,
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 2,
                                  style: BorderStyle.solid,
                                  color: Colors.white),
                              borderRadius: BorderRadius.circular(15)),
                          alignment: Alignment.center,
                          child: Row(
                            spacing: 10,
                            children: [
                              Text(
                                'Shop Now',
                                style: TextStyle(color: Colors.white),
                              ),
                              Icon(
                                Icons.arrow_right_alt,
                                color: Colors.white,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // to be contunio its the container for the products iteams
                cartIteamsView(),
                // to be contunio its the container for the products iteams   (  end   )

                Container(
                  margin: EdgeInsets.only(top: 3.h),
                  padding: EdgeInsets.all(2.h),
                  width: 90.w,
                  height: 12.h,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)),
                  child: Row(
                    spacing: 5.w,
                    children: [
                      Image(
                        image: AssetImage('assets/images/over.png'),
                        width: 100,
                        height: 100,
                        fit: BoxFit.fill,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 2.w,
                            children: [
                              Text('Special Offers'),
                              Icon(
                                Icons.local_offer,
                                color: Color(0xffF83758),
                              )
                            ],
                          ),
                          Text('We make sure you get the'),
                          Text('offer you need at best prices'),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  width: 90.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                      color: Color(0xffE7E7EB),
                      borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('assets/images/hellimage.png')),
                      Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Flat and Heels',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            'Stand a chance to get rewarded',
                            style: TextStyle(
                                fontWeight: FontWeight.w300, fontSize: 14),
                          ),
                          Container(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Categoriespage(
                                              apiNum: '1',
                                              category: "womens-shoes",
                                              imagUrl:
                                                  'assets/images/womens-shoesbackground.jpeg',
                                            )));
                              },
                              child: Container(
                                margin: EdgeInsets.only(top: 1.h, left: 10.h),
                                // width: 30.w,
                                height: 5.h,
                                padding: EdgeInsets.all(3.w),
                                decoration: BoxDecoration(
                                    color: Color(0xffF83758),
                                    borderRadius: BorderRadius.circular(15)),
                                alignment: Alignment.center,
                                child: Row(
                                  spacing: 10,
                                  children: [
                                    Text(
                                      'Visit now ',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    Icon(
                                      Icons.arrow_right_alt,
                                      color: Colors.white,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  padding: EdgeInsets.all(3.w),
                  width: 90.w,
                  height: 12.h,
                  decoration: BoxDecoration(
                      color: Color(0xffFD6E87),
                      borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Trending Products ',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Row(
                            spacing: 5,
                            children: [
                              Icon(Icons.calendar_month, color: Colors.white),
                              Text(
                                'Last Date 29/02/22 ',
                                style: TextStyle(color: Colors.white),
                              )
                            ],
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Categoriespage(
                                        apiNum: '1',
                                        category: "mens-shirts",
                                        imagUrl:
                                            'assets/images/mens-shirtsbackground.jpg',
                                      )));
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 1.h),
                          // width: 30.w,
                          height: 5.h,
                          padding: EdgeInsets.all(3.w),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 2,
                                  style: BorderStyle.solid,
                                  color: Colors.white),
                              borderRadius: BorderRadius.circular(15)),
                          alignment: Alignment.center,
                          child: Row(
                            spacing: 10,
                            children: [
                              Text(
                                'View all',
                                style: TextStyle(color: Colors.white),
                              ),
                              Icon(
                                Icons.arrow_right_alt,
                                color: Colors.white,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // to be contunio its the container for the products iteams
                cartIteamsView(),
                // to be contunio its the container for the products iteams   (  end   )

                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  width: 90.w,
                  height: 38.h,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    spacing: 2.h,
                    children: [
                      Image(
                        image: AssetImage('assets/images/new Arrivals.png'),
                        width: 93.w,
                        fit: BoxFit.fill,
                      ),
                      Padding(
                        padding: EdgeInsets.all(1.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              spacing: 5,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'New Arrivals ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                ),
                                Text(
                                  'Summer’ 25 Collections ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            ProductSdreenDart()));
                              },
                              child: Container(
                                // margin: EdgeInsets.only(top: 1.h, left: 10.h),
                                // width: 30.w,
                                height: 5.h,
                                padding: EdgeInsets.all(3.w),
                                decoration: BoxDecoration(
                                    color: Color(0xffF83758),
                                    borderRadius: BorderRadius.circular(15)),
                                alignment: Alignment.center,
                                child: Row(
                                  spacing: 10,
                                  children: [
                                    Text(
                                      'Visit now ',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    Icon(
                                      Icons.arrow_right_alt,
                                      color: Colors.white,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 2.h),
                  width: 90.w,
                  height: 42.h,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(1.h),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Sponserd',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Image(
                        image: AssetImage('assets/images/sponserd.png'),
                        width: 100.w,
                        height: 27.h,
                        fit: BoxFit.fill,
                      ),
                      Padding(
                        padding: EdgeInsets.all(1.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'up to 50% Off',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700),
                            ),
                            IconButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Categoriespage(
                                                apiNum: '1',
                                                category: "mens-shoes",
                                                imagUrl:
                                                    'assets/images/shosesbackground.jpeg',
                                              )));
                                },
                                icon: Icon(Icons.keyboard_arrow_right))
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget categories(
    {required String imageUrl,
    required String category,
    required String apiNum,
    required String imagUrlBackground,
    required BuildContext context}) {
  return Container(
    margin: EdgeInsets.only(top: 2.h, bottom: 2, left: 2.h, right: 2.w),
    child: Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Categoriespage(
                          apiNum: apiNum,
                          category: category.toLowerCase(),
                          imagUrl: imagUrlBackground,
                        )));
          },
          child: CircleAvatar(
            radius: 3.h,
            backgroundColor: Colors.black,
            child: ClipOval(
              child: Image.asset(imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter),
            ),
          ),
        ),
        Text(
          category,
          softWrap: true,
        ),
      ],
    ),
  );
}

Widget cartIteamsView() {
  return Container(
    margin: EdgeInsets.only(top: 3.h),
    padding: EdgeInsets.all(1.h),
    width: 90.w,
    height: 44.5.h,
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child:
        BlocBuilder<CartIeatemCubit, CartIteamstate>(builder: (context, state) {
      if (state is CartIteamLodingState) {
        return Center(child: CircularProgressIndicator());
      } else if (state is CartIteamLodedState) {
        return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: state.cartIteams.length,
            itemBuilder: (ele, ind) {
              return CartPage(
                iteam: state.cartIteams[ind],
                seeborder: false,
              );
            });
      }
      return Center(
        child: Text('Falid connection Please relode the page '),
      );
    }),
  );
}
