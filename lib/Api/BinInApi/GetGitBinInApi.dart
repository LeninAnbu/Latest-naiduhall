import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/BinInModel/GitBinInStockModel.dart';
import '../URL/url.dart';

class GitBinInStockAPi {
  static Future<GitBinINStockModal> getData(String bincode) async {
    try {
      final response = await http.get(
        Uri.parse(URL.url + 'GitstockDetails'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        Map map = json.decode(response.body);
       // print(map);
        if (map["data"] != null) {
          var varr = json.decode(map["data"]);
        }
        return GitBinINStockModal.fromJson(
            json.decode(response.body)); //as Map<String, dynamic>
      } else {
        //throw Exception("Error");
        //print("response : "+response.body.toString());
        return GitBinINStockModal.error(response.body == ''
            ? '${response.statusCode} Please try again!!..'
            : '${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      // throw Exception(e.toString());
      return GitBinINStockModal.error(e.toString());
    }
  }
}
