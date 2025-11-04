import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/state/cart_state.dart';
import 'package:lashin/Cart/ui/cartUiScreen.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';
import 'package:lashin/DataBase/cubit/cubit.dart';
import 'package:lashin/DataBase/state/state.dart';
import 'package:sizer/sizer.dart';
import 'package:readmore/readmore.dart';

class FavoritePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Fave',
            style: GoogleFonts.lobster(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white),
          ),
          backgroundColor: Color(0xffF83758),
        ),
        body: BlocBuilder<ShoppingCubit, ShoppingState>(
            builder: (context, state) {
          if (state is ShoppingLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ShoppingSuccess || state is ShoppingInitial) {
            return StreamBuilder<QuerySnapshot>(
                stream: context.read<ShoppingCubit>().fetchFavorites(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  final iteams = snapshot.data!.docs;
                  return GridView.builder(
                    itemCount: iteams.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 2.w,
                        crossAxisSpacing: 2.h,
                        mainAxisExtent: 47.h),
                    itemBuilder: (context, index) {
                      final item = iteams[index];
                      return GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(5),
                          margin: EdgeInsets.all(3),
                          width: 40.w,
                          height: 42.2.h,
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

                            // color: const Color.fromARGB(255, 230, 230, 230),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              print('view');
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 3,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(bottom: 10, top: 0),
                                  height: 25.h,
                                  width: 80.w,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage(item['image']),
                                      alignment: Alignment.center,
                                      fit: BoxFit.fill, // تغطية كاملة للصورة
                                    ),
                                    borderRadius: BorderRadius.circular(25),
                                    color: const Color.fromARGB(
                                        246, 189, 189, 189),
                                    // color: Colors.red
                                  ),
                                ),
                                Text(
                                  item['title'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  item['description'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '\$ ${item['price']}',
                                  maxLines: 2,
                                  overflow: TextOverflow.clip,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black45),
                                ),
                                Container(
                                  child: Row(
                                    spacing: 5,
                                    children: [
                                      Row(
                                        children: [
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/star.png')),
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/star.png')),
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/star.png')),
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/star.png')),
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/star.png')),
                                          Image(
                                              image: AssetImage(
                                                  'assets/images/emptyStar.png')),
                                        ],
                                      ),
                                      Text(
                                        item['rating'].toString(),
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => CartPageScreen(
                                                id: int.parse(item.id),
                                                title: item['title'],
                                                price: item['price'],
                                                imgUrl: item['image'],
                                                category: item['category'],
                                                rates: item['rating'],
                                                description:
                                                    item['description'],
                                              )),
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        // alignment: Alignment.center,
                                        width: 15.w,
                                        height: 3.h,
                                        decoration: BoxDecoration(
                                            color: Color(0xffF83758),
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                      IconButton(
                                          onPressed: () {
                                            context
                                                .read<ShoppingCubit>()
                                                .removeFromFavorites(item.id);
                                          },
                                          icon: Icon(
                                            Icons.favorite,
                                            color: Colors.red,
                                          ))
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                });
          }
          return Container();
        }));
  }
}
