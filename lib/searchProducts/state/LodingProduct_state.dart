import 'package:lashin/CartModel/product.dart';

abstract class Productstate {}

class ProductLodingInitState extends Productstate {}

class ProductLodingState extends Productstate {}

class ProductLodedState extends Productstate {
  final List<ProductIteam> iteam;
  ProductLodedState({required this.iteam});
}

class ProductLodingErrorState extends Productstate {}
