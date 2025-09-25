import 'package:flutter/cupertino.dart';

class CounterViewModel extends ChangeNotifier{
  int counter =  0;

  increment(){
    counter++;
    notifyListeners();
    print(counter);
  }
  decrement(){
    counter--;
    notifyListeners();
    print(counter);
  }
}