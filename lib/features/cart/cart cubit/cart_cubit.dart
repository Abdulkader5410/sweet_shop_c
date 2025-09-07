import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/main.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  Future<int> getCartLength() async {
    List<Map<String, dynamic>> cart = [];

    cart = await DatabaseHelper.getCart(
        sharedPreferences.getString("currentUser")!);
    return cart.length;
  }

  void getCartInfo() async {
    List<Map<String, dynamic>>? cart;
    emit(CartLoading());

    try {
      cart = await DatabaseHelper.getCart(
          sharedPreferences.getString("currentUser")!);

      print("CART IN CUBIT ::::>>>>  $cart");

      emit(CartLoaded(cart: cart.isEmpty ? null : cart));
    } on Exception catch (e) {
      emit(CartFailure(errMsg: e.toString()));
    }
  }

  void getPrice() async {
    double? price;
    emit(PriceLoading());

    try {
      price = await DatabaseHelper.getTotalPriceInCart(sharedPreferences.getString("currentUser")!);

      emit(PriceSuccess(pirce: price));
    } on Exception catch (e) {
      emit(PriceFailure(errMsg: e.toString()));
    }
  }

  void getQun() async {
    int? qun;
    emit(QunLoading());

    try {
      qun = await DatabaseHelper.getTotalQunInCart(sharedPreferences.getString("currentUser")!);

      emit(QunSuccess(qun: qun));
    } on Exception catch (e) {
      emit(QunFailure(errMsg: e.toString()));
    }
  }

  void addToCart(Map<String, dynamic> cart) async {
    emit(CartLoading());

    List<Map<String, dynamic>> c = await DatabaseHelper.getCart(
        sharedPreferences.getString("currentUser")!);

    for (int i = 0; i < c.length; i++) {
      if (cart['id_pro'] == c[i]['id_pro']) {
        emit(const CartFailure(errMsg: "The Product is already added"));
        return;
      }
    }

    try {
      await DatabaseHelper.addCart(cart);

      emit(const CartSuccess());
    } on Exception catch (e) {
      emit(CartFailure(errMsg: e.toString()));
    }
  }

  void modifedQunItem(Map<String, dynamic> oldCart) async {
    try {
      List<Map<String, dynamic>>? newCart;
      await DatabaseHelper.updateCart(oldCart);

      newCart = await DatabaseHelper.getCart(
          sharedPreferences.getString("currentUser")!);

      await getTotalQun();
      await getTotalPrices();

      emit(CartLoaded(cart: newCart));
    } on Exception catch (e) {
      emit(CartFailure(errMsg: e.toString()));
    }
  }

  double totalPrices = 0.0;
  Future<double> getTotalPrices() async {
    totalPrices = await DatabaseHelper.getTotalPriceInCart(sharedPreferences.getString("currentUser")!);

    return totalPrices;
  }

  int totalQun = 0;
  Future<int> getTotalQun() async {
    totalQun = await DatabaseHelper.getTotalQunInCart(sharedPreferences.getString("currentUser")!);

    return totalQun;
  }

  void deleteCart(
      {required String idPro,
      required List<Map<String, dynamic>> newCart}) async {
    try {
      await DatabaseHelper.deleteCartById(idPro);

      await getTotalQun();
      await getTotalPrices();

      emit(CartLoaded(cart: newCart));

      print("DELETED THIS CART AND PRO");
    } catch (e) {
      emit(const CartFailure(errMsg: "try again!"));
    }
  }






  void deleteAllCartUser(
      ) async {
    try {
      await DatabaseHelper.deleteAllCart();

      await getTotalQun();
      await getTotalPrices();

      emit(const CartLoaded(cart: []));

      print("DELETED All CART");
    } catch (e) {
      emit(const CartFailure(errMsg: "try again!"));
    }
  }



}
