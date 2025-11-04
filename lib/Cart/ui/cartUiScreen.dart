import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';

import 'package:lashin/searchProducts/cubit/ProductIteamLoding_cubit.dart';
import 'package:lashin/searchProducts/state/LodingProduct_state.dart';
import 'package:sizer/sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CartPageScreen extends StatefulWidget {
  final int id;
  final String title;
  final String imgUrl;
  final double price;
  final String description;
  final int imagNumber = 4;
  final double rates;
  final String category;
  final PageController Index = PageController();
  CartPageScreen(
      {required this.id,
      required this.imgUrl,
      required this.price,
      required this.title,
      required this.description,
      required this.category,
      this.rates = 5});
  @override
  State<CartPageScreen> createState() => CartPageView();
}

class CartPageView extends State<CartPageScreen> {
  final PageController Index = PageController();
  String checked = 'Small';
  List<String> sizes = ['Small', 'Medium', 'Larg', 'XLarg'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.shopping_bag))],
      ),
      body: StreamBuilder<QuerySnapshot>(
          stream: context.read<ShoppingCubit>().fetchShoppingCart(),
          builder: (context, snapshot) {
            if (!snapshot.hasData)
              return Center(child: CircularProgressIndicator());

            final items = snapshot.data!.docs;

            return ListView(
              shrinkWrap: true,
              padding: EdgeInsets.all(4.w),
              children: [
                SizedBox(
                  height: 30.h,
                  child: PageView(
                    controller: Index,
                    children: [
                      Container(
                        width: 100.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          image: DecorationImage(
                            image: NetworkImage(widget.imgUrl),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Container(
                        width: 100.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          image: DecorationImage(
                            image: NetworkImage(widget.imgUrl),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Container(
                        width: 100.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          image: DecorationImage(
                            image: NetworkImage(widget.imgUrl),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Container(
                        width: 100.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          image: DecorationImage(
                            image: NetworkImage(widget.imgUrl),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  alignment: Alignment.center,
                  child: SmoothPageIndicator(
                    controller: Index,
                    count: widget.imagNumber,
                    effect: ExpandingDotsEffect(
                      dotHeight: 10,
                      dotWidth: 15,
                      expansionFactor: 3,
                      activeDotColor: Color(0xff17223B),
                      dotColor: Colors.grey,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 1.5.h,
                    children: [
                      Text(
                        'Size',
                        style: TextStyle(
                            fontSize: 24.sp, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 90.w,
                            height: 5.h,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: sizes.length,
                                itemBuilder: (context, index) {
                                  return sizeBtn(sizes[index]);
                                }),
                          ),
                        ],
                      ),
                      Text(
                        widget.title,
                        style: TextStyle(
                            fontSize: 24.sp, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Vision Alta ${widget.title} Shoes Size (All Colours)",
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.w400),
                      ),
                      Container(
                        child: Row(
                          spacing: 5,
                          children: [
                            Row(
                              children: [
                                Image(
                                  image: AssetImage('assets/images/star.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                                Image(
                                  image: AssetImage('assets/images/star.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                                Image(
                                  image: AssetImage('assets/images/star.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                                Image(
                                  image: AssetImage('assets/images/star.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                                Image(
                                  image: AssetImage('assets/images/star.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                                Image(
                                  image:
                                      AssetImage('assets/images/emptyStar.png'),
                                  height: 3.h,
                                  fit: BoxFit.fill,
                                ),
                              ],
                            ),
                            Text(
                              '${widget.rates}',
                              style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'Product Details',
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        widget.description,
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.w500),
                      ),
                      Row(
                        spacing: 10.w,
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.read<ShoppingCubit>().addToShoppingCart(
                                    id: widget.id.toString(),
                                    title: widget.title,
                                    price: widget.price,
                                    image: widget.imgUrl,
                                    category: widget.category,
                                    description: widget.description,
                                    rating: widget.rates,
                                  );
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content:
                                    Text('${widget.title}:\n Add to Cart✅'),
                                backgroundColor: Colors.green,
                              ));
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 1.h),
                              width: 35.w,
                              height: 5.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                gradient: RadialGradient(
                                  colors: [
                                    Color(0xffF83758),
                                    Color(0xffFA7189),
                                    Colors.white
                                  ],
                                  radius: 1.3,
                                  center: Alignment.centerLeft,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(
                                    Icons.shopping_cart,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    'Add To Cart',
                                    style: TextStyle(
                                        color: Color(0xffFA7189),
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<ShoppingCubit>().addToFavorites(
                                    id: widget.id.toString(),
                                    title: widget.title,
                                    price: widget.price,
                                    image: widget.imgUrl,
                                    category: widget.category,
                                    description: widget.description,
                                    rating: widget.rates,
                                  );
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content:
                                    Text('${widget.title}:\n Add to Fave✅'),
                                backgroundColor: Colors.green,
                              ));
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 1.h),
                              width: 35.w,
                              height: 5.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                gradient: RadialGradient(
                                  colors: [
                                    Color(0xffF83758),
                                    Color(0xffFA7189),
                                    Colors.white
                                  ],
                                  radius: 1.3,
                                  center: Alignment.centerLeft,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(
                                    Icons.favorite,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    'Add To Fave',
                                    style: TextStyle(
                                        color: Color(0xffFA7189),
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 3.h,
                ),
                BlocBuilder<ProductCubit, Productstate>(
                  builder: (context, state) {
                    if (state is ProductLodingState) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is ProductLodedState) {
                      List products = state.iteam
                          .where((item) => item.Category == widget.category)
                          .toList();
                      print('lash1 ${state.iteam}');
                      print('lash1 ${products}');
                      print('lash1 widget ${widget.category}');
                      if (products.isEmpty) {
                        return Container(
                          alignment: Alignment.center,
                          margin: EdgeInsets.all(1.h),
                          child: Text('There is Not Similer Iteam'),
                        );
                      }
                      return SingleChildScrollView(
                        child: StaggeredGrid.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10.0,
                          crossAxisSpacing: 10.0,
                          children: List.generate(products.length, (index) {
                            double itemHeight = index % 4 == 0 || index % 4 == 3
                                ? 42.h
                                : 44.5.h;
                            return Container(
                              height: itemHeight,
                              child: CartPage(
                                  iteam: products[index], seeborder: true),
                            );
                          }),
                        ),
                      );
                    }
                    return Center(
                      child: Text(
                        'No match items ',
                        style: TextStyle(
                            fontSize: 22.sp, fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ],
            );
          }),
    );
  }

  Widget sizeBtn(String size) {
    return GestureDetector(
      onTap: () {
        setState(() {
          checked = size;
        });
      },
      child: Container(
        margin: EdgeInsets.only(left: 2.w),
        alignment: Alignment.center,
        width: 20.w,
        decoration: BoxDecoration(
            border: Border.all(color: Color(0xffF83758)),
            borderRadius: BorderRadius.circular(15),
            color: checked == size ? Color(0xffF83758) : Colors.transparent),
        child: Text(size),
      ),
    );
  }
}
