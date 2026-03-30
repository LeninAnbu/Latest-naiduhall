import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/BinOutModel/GetBinOutStock.dart';
import '../URL/url.dart';

class BinOutStockAPi {
  static Future<GetBinOutStockModal> getData(String bincode) async {
    print( URL.url + 'GetBinStock/$bincode');
    try {
      final response = await http.get(
        Uri.parse(
            URL.url + 'GetBinStock/$bincode'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         }
        return GetBinOutStockModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
        //throw Exception("Error");
       //print("response : "+response.body.toString());
       return GetBinOutStockModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
     // throw Exception(e.toString());
      return GetBinOutStockModal.error(e.toString());
    }
  }
}
