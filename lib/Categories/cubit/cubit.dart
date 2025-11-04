import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/CartModel/product.dart';
import 'package:lashin/Categories/logic/categApi.dart';
import 'package:lashin/Categories/state/state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoriesApi apiService;
  String category;
  String apiNum;
  late List<ProductIteam> categoriesittems;
  CategoryCubit(
      {required this.apiService, required this.category, required this.apiNum})
      : super(CategoryLodingInitState());

  feachCategoriesdata() async {
    emit(CategoryLodingState());
    try {
      final iteams =
          await apiService.getData(category: category, apiNum: apiNum);
      categoriesittems = iteams;
      emit(CategoryLodedState(iteam: categoriesittems));
    } catch (e) {
      emit(CategoryLodingErrorState());
      print("flag in categories cubit $e");
    }
  }
}
