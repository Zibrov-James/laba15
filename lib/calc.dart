import 'dart:math';

class Calc{

  late int value;

  Calc();

  int getvalue(int i){
    value = i * i - 2 * i * i * i;
    return value;
  }

}