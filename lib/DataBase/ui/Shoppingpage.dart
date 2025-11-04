import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lashin/Cart/cubit/cart_cubit.dart';
import 'package:lashin/Cart/state/cart_state.dart';
import 'package:lashin/Cart/ui/cartUiScreen.dart';
import 'package:lashin/CheckOut/CheckOut.dart';
import 'package:sizer/sizer.dart';

class ShoppingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Cart',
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
              stream: context.read<ShoppingCubit>().fetchShoppingCart(),
              builder: (context, snapshot) {
                if (!snapshot.hasData)
                  return Center(child: CircularProgressIndicator());

                final items = snapshot.data!.docs;

                return ListView.builder(
                  padding: EdgeInsets.all(2.h),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    var item = items[index];
                    return GestureDetector(
                      onTap: () {
                        // Navigator.pop(context);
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
                                      description: item['description'],
                                    )));
                      },
                      child: ListTile(
                        leading: Image.network(item['image'],
                            width: 50, height: 50, fit: BoxFit.cover),
                        title: Text(item['title']),
                        subtitle: Text(
                            '${double.tryParse(item['price'].toStringAsFixed(2)) ?? 0.0} \$ - ⭐ ${double.tryParse(item['rating'].toString()) ?? 0.0}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.add_shopping_cart,
                                  color: Colors.green),
                              onPressed: () => context
                                  .read<ShoppingCubit>()
                                  .addToShoppingCart(
                                    id: item.id,
                                    title: item['title'],
                                    price: double.tryParse(
                                            item['price'].toString()) ??
                                        0.0,
                                    image: item['image'],
                                    category: item['category'],
                                    description: item['description'],
                                    rating: item['rating'],
                                  ),
                            ),
                            Text(item['quantity'].toString()),
                            IconButton(
                              icon:
                                  Icon(Icons.remove_circle, color: Colors.red),
                              onPressed: () =>
                                  context.read<ShoppingCubit>().remove(
                                        item.id,
                                      ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is ShoppingError) {
            return Center(child: Text('حدث خطأ: ${state.error}'));
          }
          return Container();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Checkout()),
          );
        },
        backgroundColor: Color(0xffF83758),
        child: Icon(Icons.golf_course, size: 30, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Color(0xffF83758),
        child: Container(
          alignment: Alignment(0, 3),
          height: 7.h,
          child: Text(
            'Check Out',
            style: GoogleFonts.lobster(
                color: Colors.white,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
