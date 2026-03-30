import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:whms/Api/URL/url.dart';
import 'package:whms/Models/BinOutModel/BinOutPostData.dart';
import 'package:whms/Models/DataModel/OutwardDataModel.dart';

class BinOutPost {
  static Future<String> getGlobalData(List<BinOutData> data) async {
    try {
      final response = await http.post(Uri.parse(URL.url + "BinTransfer"),
          headers: {
            'Content-type': 'application/json',
          },
          body: json.encode(data.map((e) => e.tojson()).toList()));
     // print("statusCode: "+response.statusCode.toString());
      // print("body: " + response.body);
      log("json body: "+ json.encode(data.map((e) => e.tojson()).toList()));
       print("statusCode: " + response.statusCode.toString());
      if (response.statusCode == 200) {
        // print("statusCode: "+response.statusCode.toString());
        print("body: " + response.body);
     //return BinOutPostModal.fromJson(json.decode(response.body));
     return response.statusCode.toString();
      } else {
      //  print("statusCode: "+response.statusCode.toString());
      //   print("body" + response.body);
        // return BinOutPostModal.error('Error');
        return response.statusCode.toString();
      }
    } catch (e) {
     // throw Exception(e.toString());
      
      // return BinOutPostModal.error(e.toString());
      return e.toString();
    }
  }

  static void meth(List<OutwardScan> datas) {
    print("lenght" + datas.length.toString());
    var data = json.encode(datas.map((e) => e.tojson()).toList());
    print(data.toString());
  }
}
