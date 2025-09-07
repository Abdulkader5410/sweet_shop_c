import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/cubit/prod_state.dart';

class SizeProdCubit extends Cubit<Map<int, dynamic>> {
  SizeProdCubit() : super({}); // Initialize with no selection

  void setSelected(int index, dynamic item) {
    emit({index: item});
  }

  dynamic getItem(int index) {
    return state[index];
  }


}
