import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;
import 'package:lashin/CartModel/product.dart';
import 'package:lashin/home/logic/api.dart';
// import 'package:lashin/home/model/cartmodel.dart';
import 'package:lashin/home/state/state.dart';

class CartIeatemCubit extends Cubit<CartIteamstate> {
  GetIteamData apiService;
  late List<ProductIteam> products;
  CartIeatemCubit(this.apiService) : super((CartIteamLodingInitState()));
  void featchTheData() async {
    emit(CartIteamLodingState());
    try {
      final iteams = await apiService.featchData();
      products = iteams;
      emit(CartIteamLodedState(cartIteams: iteams));
    } catch (e) {
      emit(CartIteamLodingErrorState());
      print('flag cubit file>>> $e');
    }
  }
}
