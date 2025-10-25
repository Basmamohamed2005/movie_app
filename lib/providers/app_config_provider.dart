import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier {
   String local ="en";

   void ChangeLocal(String newlocal){
    local=newlocal;
    notifyListeners();
  }
}