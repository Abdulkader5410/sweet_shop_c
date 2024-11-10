import 'package:flutter_bloc/flutter_bloc.dart';

class SizeProdCubit extends Cubit<bool> {
  SizeProdCubit() : super(false);

  bool isSmall = false, isBig = false, isMid = false;

  void toggleSmallChoose() {
    isSmall = state;
    emit(!isSmall);
    isMid = false;
    isBig = false;
  }

  void toggleMidChoose() {
    isMid = state;
    emit(!isMid);
    isSmall = false;
    isBig = false;
  }

  void toggleBigChoose() {
    isBig = state;
    emit(!isBig);
    isMid = false;
    isSmall = false;
  }
}
