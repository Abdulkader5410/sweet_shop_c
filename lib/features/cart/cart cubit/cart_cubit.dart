import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  Future<int> getCartLength() async {
    List<Map<String, dynamic>> cart = [];

    cart = await DatabaseHelper.getCart();
    return cart.length;
  }

  void getCartInfo() async {
    List<Map<String, dynamic>>? cart;
    emit(CartLoading());

    try {
      cart = await DatabaseHelper.getCart();

      emit(CartLoaded(cart: cart.isEmpty ? null : cart));
    } on Exception catch (e) {
      emit(CartFailure(errMsg: e.toString()));
    }
  }

  void getPrice() async {
    double? price;
    emit(PriceLoading());

    try {
      price = await DatabaseHelper.getTotalPriceInCart();

      emit(PriceSuccess(pirce: price));
    } on Exception catch (e) {
      emit(PriceFailure(errMsg: e.toString()));
    }
  }

  void getQun() async {
    int? qun;
    emit(QunLoading());

    try {
      qun = await DatabaseHelper.getTotalQunInCart();

      emit(QunSuccess(qun: qun));
    } on Exception catch (e) {
      emit(QunFailure(errMsg: e.toString()));
    }
  }

  void addToCart(Map<String, dynamic> cart) async {
    emit(CartLoading());

    try {
      await DatabaseHelper.addCart(cart);

      emit(const CartSuccess());
    } on Exception catch (e) {
      emit(CartFailure(errMsg: e.toString()));
    }
  }
}
