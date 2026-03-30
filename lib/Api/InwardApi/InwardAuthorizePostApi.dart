import 'dart:convert';
//import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:whms/Api/URL/url.dart';
import 'package:whms/Models/DataModel/InwardDataModel.dart';
import 'package:whms/Models/InwardModel/SavePostApi.dart';

class InwardAuthorizePost {
  static String? objType;
  static Future<InwardPosttModal> getGlobalData(List<InwardScan> data) async {
    //SaveDoc
    try {
      final response = await http.post(Uri.parse(URL.url + "InwardBinInsert"),
          headers: {
            'Content-type': 'application/json',
          },
          body: json.encode(data.map((e) => e.toJsonAuthorize()).toList()));
       print("statusCode: "+response.statusCode.toString());
         print("body: " + response.body);
      if (response.statusCode == 200) {
        print("body: " +json.encode(response.body));
        return InwardPosttModal.fromJson(json.decode(response.body),response.statusCode);
      } else {
        //throw Exception("Error");
        return InwardPosttModal.error('Error',response.statusCode);
      }
    } catch (e) {
    //   throw Exception(e.toString());
      return InwardPosttModal.error(e.toString(),500);
    }
  }

  static void meth(List<InwardScan> datas) {
    print("lenght: " + datas.length.toString());
    var data = json.encode(datas.map((e) => e.toJsonAuthorize()).toList());
    debugPrint("debug print: "+data.toString());
  }
}
