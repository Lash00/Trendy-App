import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:lashin/CartModel/product.dart';

class CategoriesApi {
  Future<List<ProductIteam>> getData(
      {required String category, required String apiNum}) async {
    final url = apiNum == '0'
        ? Uri.parse('https://fakestoreapi.com/products/category/${category}')
        : Uri.parse('https://dummyjson.com/products/category/${category}');
    if (apiNum == '0') {
      try {
        final respond = await http.get(url);
        if (respond.statusCode == 200) {
          final data = jsonDecode(respond.body);
          final List<dynamic> productsList = data;

          return productsList
              .map((item) => ProductIteam.fromJson(item))
              .toList();
        } else {
          throw Exception("flag error in respond ");
        }
      } catch (e) {
        print("flag error in catch data in fake store");
        return [
          ProductIteam(
              id: 2,
              imgUrl: '',
              price: 000,
              title: 'lash',
              description: 'empty',
              Category: 'test')
        ];
      }
    }
    if (apiNum == '1') {
      try {
        final respond = await http.get(url);
        if (respond.statusCode == 200) {
          final data = jsonDecode(respond.body);
          final List<dynamic> productsList = data['products'];

          return productsList
              .map((item) => ProductIteam.fromJson(item))
              .toList();
        } else {
          throw Exception("flag error in respond ");
        }
      } catch (e) {
        print("flag error in catch data in bad one ");
        return [
          ProductIteam(
              id: 2,
              imgUrl: '',
              price: 000,
              title: 'lash',
              description: 'empty',
              Category: 'test')
        ];
      }
    }
    return [];
  }
}
