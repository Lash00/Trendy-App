import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/CartModel/product.dart';
import 'package:lashin/DataBase/Helper/dataBaseHelper.dart';
import 'package:lashin/DataBase/state/state.dart';

class DbCubit extends Cubit<CartState> {
  LocalDataBase db;
  DbCubit(this.db) : super(CartInitial());

  Future<void> loadCartItems(String tableName) async {
    emit(CartLoading());
    try {
      List<ProductIteam> items = await db.getAllItems(tableName);
      print("mmm ${items}");
      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError("Error loading database"));
    }
  }

  Future<void> addItemsTocart({
    required ProductIteam item,
    required String table,
  }) async {
    await db.addItem(table, item);
    await loadCartItems(table);
  }

  Future<void> deleteItemsFromcart({
    required ProductIteam item,
    required String table,
  }) async {
    await db.deleteProduct(table, item);
    await loadCartItems(table);
  }

  Future<void> printItems() async {
    db.printCartItems();
  }
}
