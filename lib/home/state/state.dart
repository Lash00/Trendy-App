import 'package:lashin/CartModel/product.dart';
// import 'package:lashin/home/model/cartmodel.dart';

abstract class CartIteamstate {}

class CartIteamLodingInitState extends CartIteamstate {}

class CartIteamLodingState extends CartIteamstate {}

class CartIteamLodedState extends CartIteamstate {
  final List<ProductIteam> cartIteams;
  CartIteamLodedState({required this.cartIteams});
}

class CartIteamLodingErrorState extends CartIteamstate {}
