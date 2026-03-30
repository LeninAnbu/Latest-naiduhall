import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/StockAuditModel/StockAuditListModel.dart';
import '../URL/url.dart';

class StockAuditListAPi {
  static Future<StockAuditListModal> getData() async {
    try {
      final response = await http.get(
        Uri.parse(
            URL.url + 'Auditforscan'),
        headers: {"Content-Type": "application/json"},
      );
         print(response.statusCode);

      if (response.statusCode == 200) {
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         }
        return StockAuditListModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
        //throw Exception("Error");
       //print("response : "+response.body.toString());
       return StockAuditListModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
     // throw Exception(e.toString());
      return StockAuditListModal.error(e.toString());
    }
  }
}
