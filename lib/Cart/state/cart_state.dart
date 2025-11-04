abstract class ShoppingState {}

class ShoppingInitial extends ShoppingState {}

class ShoppingLoading extends ShoppingState {}

class ShoppingSuccess extends ShoppingState {}

class ShoppingError extends ShoppingState {
  final String error;
  ShoppingError(this.error);
}
