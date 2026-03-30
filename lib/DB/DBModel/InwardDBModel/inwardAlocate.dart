// ignore_for_file: file_names
const String tableinwardAllocate = "inwardAllocate";
class InwardAllocateTable{
 static const String lineID = "LineID";
 static const String listID = "ListID";
 static const String tagID = "TagID";
 static const String name = "Name";
 static const String cardCode = "CardCode";
 static const String cardName = "CardNAme";
 static const String itemCode = "ItemCode";
 static const String itemName = "ItemName";
 static const String docNum = "DocNum";
 static const String docDate = "DocDate";
 static const String quantity = "Quantity";
 static const String tagCode = "TagCode";
 static const String tagSeqNo = "TagSeqNo";
 static const String binNo = "BinNo";
 static const String binOrder = "BinOrder";
}
class InwardAllocate{

InwardAllocate({
  required this.qty,
  required this.tagCode, 
  required this.tagID,
  required this.lineID,
  required this.binNo,
  required this.cardCode,
  required this.cardName,
  required this.docDate,
  required this.docNum,
  required this.itemCode,
  required this.itemName,
  required this.listID,
  required this.name,
  required this.tagSeqNo,
  required this.binOrder
});
final int lineID;
final int listID;
final int tagID;
final String name ;
final String cardCode ;
final String cardName ;
final String itemCode ;
final String itemName ;
final String tagCode ;
final String binNo ;
final double qty ;
final String docNum;
final String docDate ;
final String tagSeqNo ;
final int binOrder;

Map<String , Object?> toMap()=>{
  InwardAllocateTable.tagID:tagID,
  InwardAllocateTable.lineID:lineID,
  InwardAllocateTable.listID:listID,
  InwardAllocateTable.name:name,
  InwardAllocateTable.cardCode:cardCode,
  InwardAllocateTable.cardName:cardName,
  InwardAllocateTable.itemCode:itemCode,
  InwardAllocateTable.itemName:itemName,
  InwardAllocateTable.tagCode:tagCode,
  InwardAllocateTable.binNo:binNo,
  InwardAllocateTable.docNum:docNum,
  InwardAllocateTable.docDate:docDate,
  InwardAllocateTable.quantity:qty,
  InwardAllocateTable.tagSeqNo:tagSeqNo,
  InwardAllocateTable.binOrder:binOrder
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