import 'dart:convert';
//import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:whms/Api/URL/url.dart';
import 'package:whms/Models/DataModel/OutwardDataModel.dart';
import 'package:whms/Models/OutwardModel/OutwardPostModel.dart';


class PickSlipPost {
  static String? objType;

  static Future<OutwardPosttModal> getGlobalData(List<OutwardScan> data) async {
    //SaveDoc
    try {
      final response = await http.post(Uri.parse(URL.url + "OutwardBinInsert"),
          headers: {
            'Content-type': 'application/json',
          },
          body: json.encode(data.map((e) => e.toAuthir()).toList()));
      print("statusCode: "+response.statusCode.toString());
      print("body: "+response.body .toString());

      if (response.statusCode == 200) {
   
        return OutwardPosttModal.fromJson(json.decode(response.body),response.statusCode);
      } else {

        return OutwardPosttModal.error('Error',response.statusCode);
      }
    } catch (e) {
      // throw Exception(e.toString());
      
      return OutwardPosttModal.error(e.toString(),500);
    }
  }

  static void meth(List<OutwardScan> datas) {
    print("lenght" + datas.length.toString());
    var data = json.encode(datas.map((e) => e.toAuthir()).toList());
    print(data.toString());
  }
}
