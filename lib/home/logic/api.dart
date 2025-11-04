import 'package:http/http.dart' as http;
import 'package:lashin/CartModel/product.dart';
import 'dart:convert';

// import 'package:lashin/home/model/cartmodel.dart';

class GetIteamData {
  List allPrduct = [];
  Future<List<ProductIteam>> featchData() async {
    final Url = Uri.parse('https://fakestoreapi.com/products');
    // Uri.parse('https://dummyjson.com/products/category/smartphones');
    final repo = await http.get(Url);
    if (repo.statusCode == 200) {
      final List<dynamic> data = json.decode(repo.body);
      List<ProductIteam> allProducts = [];
      // for (var cart in data['products']) {
      for (var product in data) {
        allProducts.add(ProductIteam.fromJson(product));
      }
      // }
      return allProducts;
      // return data.map((json) => ProductIteam.fromJson(json)).toList();
    } else
      throw Exception('flag cant featch the data in Api file');
  }
}
