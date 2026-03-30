import 'package:flutter/material.dart';

class Fields{
  String first;
  String second;
  String third;

  String nextScanItemCode;
  String nextScanBatchCode;
  String nextScanBinCode;
  List<ItemCode> itemcode;
  Fields({
    required this.first,
    required this.second,
    required this.third,
    required this.nextScanBatchCode,
    required this.nextScanBinCode,
    required this.nextScanItemCode,
    required this.itemcode
  });


}

class ItemCode{
  String  camera;
  String manualType;
  String scanHead;
  ItemCode({
    required this.camera,
    required this.manualType,
    required this.scanHead
  });
}


class SecondContainer{

  String names;
  IconData icon;
  Color color;
  /// Icon? icon;

  SecondContainer({
    required this.icon,
    required this.names,
    required this.color,

  });
}

class FirstContainer{
  String? names;
  String values;

  FirstContainer({
    required this.values,
     this.names
  });
}