import 'package:lashin/CartModel/product.dart';

abstract class CategoryState {}

class CategoryLodingInitState extends CategoryState {}

class CategoryLodingState extends CategoryState {}

class CategoryLodedState extends CategoryState {
  final List<ProductIteam> iteam;
  CategoryLodedState({required this.iteam});
}

class CategoryLodingErrorState extends CategoryState {}
