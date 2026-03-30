import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/StockAuditModel/StockAdModelBinVali.dart';
import '../URL/url.dart';

class StockAuditBinValidateAPi {
  static Future<StockAuditBinValiModal> getData(String id, String bincode) async {
    print(URL.url + 'GetbindetailsforAudit/$id/$bincode');
    try {
      final response = await http.get(
        Uri.parse(
            URL.url + 'GetbindetailsforAudit/$id/$bincode'),
        headers: {"Content-Type": "application/json"},
      );
         print(response.statusCode);

      if (response.statusCode == 200) {
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         }
        return StockAuditBinValiModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
        //throw Exception("Error");
       //print("response : "+response.body.toString());
       return StockAuditBinValiModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
     // throw Exception(e.toString());
      return StockAuditBinValiModal.error(e.toString());
    }
  }
}
