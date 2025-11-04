import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:lashin/Btns/Btns.dart';
import 'package:lashin/Cart/widget/cart_Look.dart';
import 'package:lashin/DataBase/ui/FavePage.dart';
import 'package:lashin/DataBase/ui/Shoppingpage.dart';
import 'package:lashin/searchProducts/cubit/ProductIteamLoding_cubit.dart';
// import 'package:lashin/Products/logic/Api.dart';
import 'package:lashin/searchProducts/state/LodingProduct_state.dart';
// import 'package:lashin/searchProducts/ui/fave_product_screen.dart';
// import 'package:lashin/searchProducts/ui/shoping_prouct_screen.dart';
import 'package:sizer/sizer.dart';

class ProductSdreenDart extends StatelessWidget {
  int small = 0;
  ProductSdreenDart({super.key});
  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: key,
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
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Colors.black,
              ),
              onTap: () {},
              title: Text('Logn out'),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 5.h, left: 2.h, right: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          onPressed: () {
                            key.currentState?.openDrawer();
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
                    child: TextField(
                      autofocus: true,
                      onChanged: (query) =>
                          context.read<ProductCubit>().filter(query),
                      decoration: const InputDecoration(
                        labelText: 'Search For Products',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<ProductCubit, Productstate>(
                    builder: (context, state) {
                      if (state is ProductLodingState) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (state is ProductLodedState) {
                        return SingleChildScrollView(
                          child: StaggeredGrid.count(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10.0,
                            crossAxisSpacing: 10.0,
                            children:
                                List.generate(state.iteam.length, (index) {
                              double itemHeight =
                                  index % 4 == 0 || index % 4 == 3
                                      ? 42.h
                                      : 44.h;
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
                        child: Text(
                          'No match items ',
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final mainNav = context.findAncestorStateOfType<Btns>();
          if (mainNav != null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => MainBtnNavigation()),
            );
          } else {
            Navigator.pop(context);
          }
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
