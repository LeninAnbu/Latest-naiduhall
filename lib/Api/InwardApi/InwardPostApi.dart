import 'dart:convert';
//import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:whms/Api/URL/url.dart';
import 'package:whms/Models/DataModel/InwardDataModel.dart';

import '../../Models/InwardModel/SavePostApi.dart';

class InwardPost {
  static String? objType;

  static Future<InwardPosttModal> getGlobalData(List<InwardScan> data) async {
    //SaveDoc
    try {
      final response = await http.post(Uri.parse(URL.url + "InwardBinInsert"),
          headers: {
            'Content-type': 'application/json',
          },
          body: json.encode(data.map((e) => e.tojson()).toList()));
       print("statusCode: "+response.statusCode.toString());
         print("body: " + response.body);
      if (response.statusCode == 200) {
        return InwardPosttModal.fromJson(json.decode(response.body),response.statusCode);
      } else {
        return InwardPosttModal.error('Error',response.statusCode);
      }
    } catch (e) {
      // throw Exception(e.toString());
      return InwardPosttModal.error(e.toString(),500);
    }
  }

  static void meth(List<InwardScan> datas) {
    print("lenght" + datas.length.toString());
    var data = json.encode(datas.map((e) => e.tojson()).toList());
    print(data.toString());
  }
}
