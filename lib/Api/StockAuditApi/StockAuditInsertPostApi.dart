import 'dart:convert';
import 'dart:developer';
//import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:whms/Api/URL/url.dart';
import 'package:whms/Models/DataModel/OutwardDataModel.dart';
import '../../DB/DBModel/StockAudit.dart/BinStockAudit.dart';
import '../../Models/StockAuditModel/StockAuditPostModel.dart';


class StockAuditInsertPost {
  static String? objType;

  static Future<StockInsertPosttModal> getGlobalData(List<BinStockAudit> data) async {
    //SaveDoc
    try {
      final response = await http.post(Uri.parse(URL.url + "auditScanInsert"),
          headers: {
            'Content-type': 'application/json',
          },
          body: json.encode(data.map((e) => e.tojson()).toList()));
     // print("statusCode: "+response.statusCode.toString());
   //   print("body: " + response.body);
     // log("json body: "+ json.encode(data.map((e) => e.tojson()).toList()));
     //S  print("statusCode: " + response.statusCode.toString());
      if (response.statusCode == 200) {
        // print("statusCode: "+response.statusCode.toString());
        // print("body: " + response.body);
     return StockInsertPosttModal.fromJson(json.decode(response.body));
      } else {
      //  print("statusCode: "+response.statusCode.toString());
      //   print("body" + response.body);
        return StockInsertPosttModal.error('Error');
      }
    } catch (e) {
     // throw Exception(e.toString());
      
      return StockInsertPosttModal.error(e.toString());
    }
  }

  static void meth(List<OutwardScan> datas) {
    print("lenght" + datas.length.toString());
    var data = json.encode(datas.map((e) => e.tojson()).toList());
    print(data.toString());
  }
}
