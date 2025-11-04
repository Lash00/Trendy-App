import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:lashin/CartModel/product.dart';

class GetProductData {
  List allPrduct = [];
  Future<List<ProductIteam>> featchData() async {
    final Url = Uri.parse('https://fakestoreapi.com/products');
    final url2 = Uri.parse('https://dummyjson.com/products');
    // Uri.parse('https://dummyjson.com/products/category/smartphones');
    final repo = await http.get(Url);
    if (repo.statusCode == 200) {
      final List<dynamic> data = json.decode(repo.body);
      List<ProductIteam> allProducts = [];
      // for (var cart in data['products']) {
      for (var product in data) {
        allProducts.add(ProductIteam.fromJson(product));
      }
      final repo2 = await http.get(url2);
      if (repo2.statusCode == 200) {
        final data = jsonDecode(repo2.body);
        allProducts.addAll((data['products'] as List)
            .map((json) => ProductIteam.fromJson(json)));
      }
      // }
      return allProducts;
      // return data.map((json) => ProductIteam.fromJson(json)).toList();
    } else
      throw Exception('flag cant featch the data in Api file');
  }

  // getSimiller({required String category}){
  //   List products=

  // }
}
