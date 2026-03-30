

// ignore_for_file: file_names
const String tablename = "inward";
class Columns{
 static const String lineID = "LineID";
 static const String tagID = "TagID";
 static const String tagCode = "TagCode";
 static const String bincode = "BinCode";
 static const String qty = "Qty";
 static const String dateTime = "ScanTime";
}
class InwardDoc{
final int? id;
final int tagID;
final String tagCode ;
final String bincode ;
final double qty ;
final int lineID;
final String dateTime;
//final int alterphone ;

InwardDoc({
  this.id,
 required this.dateTime,
  required this.bincode, 
  required this.qty,
  required this.tagCode, 
  required this.tagID,
  required this.lineID
});

Map<String , Object?> toMap()=>{
  Columns.tagID:tagID,
  Columns.tagCode:tagCode,
  Columns.bincode:bincode,
  Columns.qty:qty,
  Columns.lineID:lineID
};

//  Map<String, dynamic> tojson() {
//   Map<String, dynamic> map = {
//         "DocEntry": docEntry,
//         "ItemCode": itemCode,
//         "BinLocation": binCode,
//         "SerialNo": serialNum,
//         "LineNum": lineNum.toString(),
//       };
//      return map;
//   }
}