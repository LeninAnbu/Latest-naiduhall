

// ignore_for_file: file_names
const String owtablename = "outward";
class OWColumns{
 static const String lineID = "LineID";
 static const String tagID = "TagID";
 static const String tagCode = "TagCode";
 static const String bincode = "BinCode";
 static const String qty = "Qty";
 static const String dateTime = "ScanTime";
}
class OutwardDoc{
final int? id;
final int tagID;
final String tagCode ;
final String bincode ;
final double qty ;
final int lineID;
final String dateTime;

OutwardDoc({
 this.id,
 required this.dateTime,
  required this.bincode, 
  required this.qty,
  required this.tagCode, 
  required this.tagID,
  required this.lineID
});

Map<String , Object?> toMap()=>{
 OWColumns.tagID:tagID,
  OWColumns.tagCode:tagCode,
  OWColumns.bincode:bincode,
  OWColumns.qty:qty,
  OWColumns.lineID:lineID
};
}