import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;
import 'package:lashin/searchProducts/logic/Api.dart' show GetProductData;
import 'package:lashin/CartModel/product.dart' show ProductIteam;
import 'package:lashin/searchProducts/state/LodingProduct_state.dart';

class ProductCubit extends Cubit<Productstate> {
  GetProductData apiService;
  late List<ProductIteam> products;
  ProductCubit(this.apiService) : super(ProductLodingInitState());
  void featchTheData() async {
    emit(ProductLodingState());
    try {
      final iteams = await apiService.featchData();
      products = iteams;
      emit(ProductLodedState(iteam: iteams));
    } catch (e) {
      emit(ProductLodingErrorState());
      print('flag cubit file>>> $e');
    }
  }

  void filter(String query) {
    if (query.isEmpty) {
      emit(ProductLodedState(iteam: products));
    }
    final filter = products.where((product) {
      return product.title.toLowerCase().contains(query.toLowerCase());
    }).toList();
    emit(ProductLodedState(iteam: filter));

    if (filter.isEmpty) {
      emit(ProductLodingErrorState());
    } else {
      emit(ProductLodedState(iteam: filter));
    }
  }
}
