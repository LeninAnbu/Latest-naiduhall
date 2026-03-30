// ignore_for_file: file_names
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:whms/DB/DBModel/InwardDBModel/BinCodeModelInward.dart';
import 'package:whms/DB/DBModel/InwardDBModel/InwardDBModel.dart';
import 'package:whms/DB/DBModel/InwardDBModel/inwardAlocate.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/BinOutWardModel.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/OutWardAllocate.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/OutWardDBModel.dart';
import 'package:whms/DB/DBModel/InwardDBModel/TagCodeModel.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/TagCodeOutwardModel.dart';
import 'package:whms/DB/DBModel/PickSlipModel/PickSlipDBModel.dart';

import 'DBModel/StockAudit.dart/BinStockAudit.dart';
import 'DBModel/StockAudit.dart/StockAuditDataModelDB.dart';

class DBHelper {
  Future<Database> createDB() async {
    String path = await getDatabasesPath();
    //  print("path: "+path);
    return openDatabase(join(path, 'document.db'),
        onCreate: (database, version) async {
      await database.execute('''
           create table $tablename(
             Id integer primary key autoincrement,
             ${Columns.lineID} integer not null,
             ${Columns.tagID} integer not null,
             ${Columns.tagCode} varchar not null,
             ${Columns.bincode} varchar not null,
             ${Columns.qty} decimal not null,
             ${Columns.dateTime} varchar not null)
        ''');
        await database.execute('''
           create table $owtablename(
             Id integer primary key autoincrement,
             ${OWColumns.lineID} integer not null,
             ${OWColumns.tagID} integer not null,
             ${OWColumns.tagCode} varchar not null,
             ${OWColumns.bincode} varchar not null,
             ${OWColumns.qty} decimal not null,
             ${OWColumns.dateTime} varchar not null)
        ''');
          await database.execute('''
           create table $tableinwardAllocate(
             Id integer primary key autoincrement,
             ${InwardAllocateTable.lineID} integer not null,
             ${InwardAllocateTable.listID} integer not null,
             ${InwardAllocateTable.tagID} integer not null,
             ${InwardAllocateTable.name} varchar not null,
             ${InwardAllocateTable.cardCode} varchar not null,
             ${InwardAllocateTable.cardName} varchar not null,
             ${InwardAllocateTable.itemCode} varchar not null,
             ${InwardAllocateTable.itemName} varchar not null,
             ${InwardAllocateTable.docNum} varchar not null,
             ${InwardAllocateTable.docDate} varchar not null,
             ${InwardAllocateTable.quantity} decimal not null,
             ${InwardAllocateTable.tagCode} varchar not null,
             ${InwardAllocateTable.tagSeqNo} varchar not null,
             ${InwardAllocateTable.binOrder} integer not null,
             ${InwardAllocateTable.binNo} varchar not null)
        ''');
           await database.execute('''
           create table $tableOutwardAllocate(
             Id integer primary key autoincrement,
             ${OutwardAllocateTable.lineID} integer not null,
             ${OutwardAllocateTable.listID} integer not null,
             ${OutwardAllocateTable.tagID} integer not null,
             ${OutwardAllocateTable.cardCode} varchar not null,
             ${OutwardAllocateTable.cardName} varchar not null,
             ${OutwardAllocateTable.itemCode} varchar not null,
             ${OutwardAllocateTable.itemName} varchar not null,
             ${OutwardAllocateTable.docNum} varchar not null,
             ${OutwardAllocateTable.docDate} varchar not null,
             ${OutwardAllocateTable.quantity} decimal not null,
             ${OutwardAllocateTable.tagCode} varchar not null,
             ${OutwardAllocateTable.pickListNo} integer not null,
             ${OutwardAllocateTable.binOrder} integer not null,
             ${OutwardAllocateTable.binNo} varchar not null)
        ''');

                await database.execute('''
           create table $tablePickSlip(
             Id integer primary key autoincrement,
             ${PickSlipTable.lineID} integer not null,
             ${PickSlipTable.AppDeviceCode} varchar,
             ${PickSlipTable.AppQty} integer,
             ${PickSlipTable.AppScanTime} varchar,
             ${PickSlipTable.DeviceCode} varchar not null,
             ${PickSlipTable.InWardItemId} integer not null,
             ${PickSlipTable.ItemCode} varchar not null,
             ${PickSlipTable.ItemName} varchar not null,
             ${PickSlipTable.Qty} integer not null,
             ${PickSlipTable.ScanId} integer not null,
             ${PickSlipTable.ScanTime} varchar not null,
             ${PickSlipTable.TagNo} varchar not null,
             ${PickSlipTable.bin} varchar not null,
             ${PickSlipTable.status} integer not null)
        ''');

         await database.execute('''
           create table $tableStockAuditAllocate(
             Id integer primary key autoincrement,
             ${StockAllocateTable.auditID} integer not null,
             ${StockAllocateTable.barCode} varchar not null,
             ${StockAllocateTable.binCode} varchar not null,
             ${StockAllocateTable.Qty} integer not null,
             ${StockAllocateTable.deviceCode} varchar not null,
             ${StockAllocateTable.scanID} integer not null,
             ${StockAllocateTable.scanTime} varchar not null
            )
        ''');

            await database.execute('''
           create table $tableNetworkMonitor(
             TMSId integer primary key autoincrement,
             ${NetworkMonitorTable.dateTime} varchar not null,
             ${NetworkMonitorTable.timeMS} varchar not null
            )
        ''');
    }, version: 1);
  }

  /// ms of 
  
     Future insertTimeMS(List<NetworkMonitorData> values) async {
    final Database db = await createDB();
    var data = values.map((e) => e.toMap()).toList();
     var batch = db.batch();
     data.forEach((es) async{
       batch.insert(tableNetworkMonitor, es);
      });
     batch.commit();
  }

  // Future insertTable(InwardDoc values, String tableName) async {
  //   final Database db = await createDB();
  //   final id = await db.insert(tableName, values.toMap());
  // }

   Future insertInwardAlocate(List<InwardAllocate> values, String tableinwardAllocate) async {
    final Database db = await createDB();
   // final id = await db.insert(tableinwardAllocate, values.toMap());
    var data = values.map((e) => e.toMap()).toList();
    //print("data: len: "+data.length.toString());
     var batch = db.batch();
     data.forEach((es) async{
       batch.insert(tableinwardAllocate, es);
      // print("Batchhhh...");
      });
     batch.commit();
  }

   Future<List<InwardDoc>> getAllInwardData(String LineID) async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM inward WHERE LineID = "$LineID"');
    // PageState.cst = result;
    // var result = await db.
   // print(result.toList());

    return List.generate(result.length, (i) {
      return InwardDoc(
        id: int.parse(result[i]['Id'].toString()),
          bincode: result[i]['BinCode'].toString(),
          qty: double.parse(result[i]['Qty'].toString()),
          tagCode: result[i]['TagCode'].toString(),
          tagID: int.parse(result[i]['TagID'].toString()),
          lineID: int.parse(result[i]['LineID'].toString()),
          dateTime: result[i]['ScanTime'].toString(),
          );
    });
  }

    Future<List<InwardAllocate>> getInwardAllocate() async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM inwardAllocate');
    // PageState.cst = result;
    // var result = await db.
//     print("Saved AllocATE: "+result.toList().toString());
// print("Saved AllocATE length: "+result.length .toString());

    return List.generate(result.length, (i) {
      return InwardAllocate(
        qty: double.parse(result[i]['Quantity'].toString()),
        tagCode:  result[i]['TagCode'].toString(),  
        tagID: int.parse(result[i]['TagID'].toString()), 
        lineID: int.parse(result[i]['LineID'].toString()), 
        binNo:  result[i]['BinNo'].toString(), 
        cardCode:  result[i]['CardCode'].toString(), 
        cardName: result[i]['CardNAme'].toString(), 
        docDate:  result[i]['DocDate'].toString(), 
        docNum:  result[i]['DocNum'].toString(), 
        itemCode:  result[i]['ItemCode'].toString(), 
        itemName: result[i]['ItemName'].toString(), 
        listID: int.parse(result[i]['ListID'].toString()), 
        name:  result[i]['Name'].toString(),  
        tagSeqNo:  result[i]['TagSeqNo'].toString(),
        binOrder: int.parse(result[i]['BinOrder'].toString()), 
        );
    });
  }
    Future<int?> isExistsAllocateInward(String Id, String table) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT count(*) cntz FROM $table WHERE LineID = "$Id"  ',
    );
    int? exists = Sqflite.firstIntValue(result);
   // print("data: present in DB $exists");
    return exists; //its retur 1 if its present
  }

   Future<void> deleteAllocateInward(String Id,) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM inwardAllocate');
   // print("Saved AllocATE111: "+result.length .toString());

    var id = await db.rawQuery(
      "DELETE FROM inwardAllocate WHERE LineID='$Id' ",
    );
   // print("deletedd id: " + id.toString());
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM inwardAllocate');
  //  print("Saved AllocATE222: "+result2.length.toString());
  }

     Future<void> deleteInward(String Id,) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM inward');
    print("Saved inward111: "+result.length.toString());

    var id = await db.rawQuery(
      "DELETE FROM inward WHERE LineID='$Id' ",
    );
   // print("deletedd id: " + id.toString());
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM inward');
   // print("Saved inward:2222 "+result2.length.toString());
  }

 
  Future<List<Bin>>   binViewInward(String Id) async {
    final Database db = await createDB();
     final List<Map> result = await db.rawQuery(
   """select * from (
 SELECT IA.BinNo BinNo, (Quantity) AllocatedQty, ifnull(Sum(Qty),0) ScannedQty, BinOrder,
 case WHEN SUM(Quantity) = ifnull(Sum(Qty),0) THEN 1 else 0 end BinStatus
  FROM (SELECT LineId,BinNo,BinOrder,Sum(Quantity) Quantity 
  from inwardAllocate
  Group By LineId,BinNo) IA 
  Left Join (SELECT LineId,BinCode,Sum(Qty) Qty 
  from inward 
  Group By LineId,BinCode) I on IA.LineID = I.LineID And Case when IA.BinNo = ' ' Then I.BinCode Else IA.BinNo End = I.BinCode  
  where IA.LineID = $Id
  Group By IA.BinNo, IA.Quantity) Tbl order by Tbl.BinStatus, Tbl.BinOrder"""
  
    );
    // result.forEach((element) {
    //   print(element);
    // });
  List<Bin> Bins =[];
  for(int i=0;i<result.length;i++){
    Bins.add( Bin(allocatedQty: result[i]["AllocatedQty"].toString(), ScannedQty: result[i]["ScannedQty"].toString(), bin: result[i]["BinNo"]));
  }
  return Bins;    
   }
   Future<List<TagCode>>    tagViewInward(String Id,String binNo) async {//Future<List<Bin>>
    final Database db = await createDB();
   final List<Map<String, Object?>> result = await db.rawQuery(
      """SELECT * FROM ( SELECT IA.TagCode,IA.ItemCode,IA.ItemName, Sum(Quantity) AllocatedQty, 
      ifnull(Sum(Qty),0) ScannedQty , CASE WHEN Sum(Quantity) = ifnull(Sum(Qty),0) THEN 1 ELSE 0 END TagStatus
      FROM inwardAllocate IA 
      Left Join (select LineId,TagID, Sum(Qty) Qty From inward Group by LineID,TagId) I on IA.LineID = I.LineID And IA.TagID = I.TagID 
      WHERE IA.LineID = "$Id" and (IA.BinNo = "$binNo" OR IA.BinNo =" ") 
      Group By IA.TagCode,IA.ItemCode,IA.ItemName) TBL
      Order By TagStatus """,
    );
    // result.forEach((element) {
    //   print(element);
    // });
    // print("tagg: "+result.length.toString());
      return List.generate(result.length, (i){
    //    print("resultssss2222: $result");
        return TagCode(
          allocatedQty: result[i]["AllocatedQty"].toString(),
           ScannedQty: result[i]["ScannedQty"].toString(),
           tagCode:  result[i]["TagCode"].toString(),
            itemCode:  result[i]["ItemCode"].toString(),
             itemName:  result[i]["ItemName"].toString());
      });
    }
  
    Future<void> inserInwardDetails(String binNo, String tagCode, String lineID,String qty,String dateTime) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT TagID FROM inwardAllocate where (BinNo = "$binNo" or BinNo = " ") AND TagCode = "$tagCode" AND LineID ="$lineID" ',
    );
    print("result in DB: $result");

    int? exists = Sqflite.firstIntValue(result);

    var result2= await  db.rawInsert('INSERT INTO inward(LineID,TagID,TagCode,BinCode,Qty,ScanTime) VALUES($lineID,$exists,"$tagCode","$binNo",$qty,"$dateTime")');

print('$result2  INSERT INTO inward(LineID,TagID,TagCode,BinCode,Qty,ScanTime) VALUES($lineID,$exists,"$tagCode","$binNo",$qty,$dateTime)');
  }

  // Future <void> ddd(String binNo,exists, String tagCode, String lineID,String qty)async{
  //   final Database db = await createDB();
  //   print("12345");
  //     int result2=  await db.rawInsert('INSERT INTO inward(LineID,TagID,TagCode,BinCode,Qty) VALUES(3,10,"1234516","1AR01B02",1)');
  // print(result2.toString());
  // }


   Future<void> deleteInwardScannedQty(String Id,String binNo) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM inward');

    var id = await db.rawQuery(
      "DELETE FROM inward WHERE LineID='$Id'",//and BinCode = '$binNo'
    );
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM inward');
     // print("deleted");
  }

  //outWard ----

    Future insertOutwardAlocate(List<OutwardAllocate> values, String tableOutwardAllo) async {
    final Database db = await createDB();
   // final id = await db.insert(tableOutwardAllo, values.toMap());
    var data = values.map((e) => e.toMap()).toList();
    //print("data: len: "+data.length.toString());
     var batch = db.batch();
     data.forEach((es) async{
       batch.insert(tableOutwardAllo, es);
      // print("Batchhhh...");
      });
     batch.commit();
  }

  Future<List<OutwardDoc>> getAllOutwardData(String LineID) async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM outward WHERE LineID = "$LineID"');
    // PageState.cst = result;
    // var result = await db.
   // print(result.toList());

    return List.generate(result.length, (i) {
      return OutwardDoc(
        id: int.parse(result[i]['Id'].toString()),
          bincode: result[i]['BinCode'].toString(),
          qty: double.parse(result[i]['Qty'].toString()),
          tagCode: result[i]['TagCode'].toString(),
          tagID: int.parse(result[i]['TagID'].toString()),
          lineID: int.parse(result[i]['LineID'].toString()),
          dateTime: result[i]['ScanTime'].toString(),
          );
    });
  }
        Future<List<OutwardAllocate>> getOutwardAllocate() async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM outwardAllocate');
    // PageState.cst = result;
    // var result = await db.
  //  print("Saved AllocATE: "+result.toList().toString());

    return List.generate(result.length, (i) {
      return OutwardAllocate(
        qty: double.parse(result[i]['Quantity'].toString()),
        tagCode:  result[i]['TagCode'].toString(),  
        tagID: int.parse(result[i]['TagID'].toString()), 
        lineID: int.parse(result[i]['LineID'].toString()), 
        binNo:  result[i]['BinNo'].toString(), 
        cardCode:  result[i]['CardCode'].toString(), 
        cardName: result[i]['CardNAme'].toString(), 
        docDate:  result[i]['DocDate'].toString(), 
        docNum:  result[i]['DocNum'].toString(), 
        itemCode:  result[i]['ItemCode'].toString(), 
        itemName: result[i]['ItemName'].toString(), 
        listID: int.parse(result[i]['ListID'].toString()), 
       // name:  result[i]['Name'].toString(),  
        pickListNo:  result[i]['PickListNo'].toString(),
        binOrder: int.parse(result[i]['BinOrder'].toString()), 
        );
    });
  }
    Future<int?> isExistsOutwardAllocate(String Id, String table) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT count(*) cntz FROM $table WHERE LineID = "$Id"  ',
    );
    int? exists = Sqflite.firstIntValue(result);
   // print("data: present in DB $exists");
    return exists; //its retur 1 if its present
  }

   Future<void> deleteOutwardAllocate(String Id,) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM outwardAllocate');
   // print("Saved AllocATE111: "+result.length .toString());

    var id = await db.rawQuery(
      "DELETE FROM outwardAllocate WHERE LineID='$Id' ",
    );
   // print("deletedd id: " + id.toString());
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM outwardAllocate');
  //  print("Saved AllocATE222: "+result2.length.toString());
  }

     Future<void> deleteOutward(String Id,) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM outward');
    print("Saved outward111: "+result.length.toString());

    var id = await db.rawQuery(
      "DELETE FROM outward WHERE LineID='$Id' ",
    );
   // print("deletedd id: " + id.toString());
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM outward');
   // print("Saved outward:2222 "+result2.length.toString());
  }

 
  Future<List<BinOutward>>   binViewOutward(String Id) async {//Future<List<Bin>>
    final Database db = await createDB();
     final List<Map> result = await db.rawQuery(
//    """select * from (
//  SELECT IA.BinNo, SUM(Quantity) AllocatedQty, ifnull(Sum(Qty),0) ScannedQty, BinOrder,
//  case WHEN SUM(Quantity) = ifnull(Sum(Qty),0) THEN 1 else 0 end BinStatus
//   FROM outwardAllocate IA Left Join (SELECT LineId,TagID,Sum(Qty) Qty 
//   from outward 
//   Group By LineId,TagID) I on IA.LineID = I.LineID And IA.TagID = I.TagID  
//   where IA.LineID = $Id
//   Group By IA.BinNo) Tbl order by Tbl.BinStatus, Tbl.BinOrder"""

"""
select * from (
 SELECT IA.BinNo, SUM(Quantity) AllocatedQty, ifnull(Sum(Qty),0) ScannedQty, BinOrder,
 case WHEN SUM(Quantity) = ifnull(Sum(Qty),0) THEN 1 else 0 end BinStatus
  FROM (SELECT LineId,BinNo,BinOrder,Sum(Quantity) Quantity 
  from outwardAllocate
  Group By LineId,BinNo) IA 
  Left Join (SELECT LineId,BinCode,Sum(Qty) Qty 
  from outward 
  Group By LineId,BinCode) I on IA.LineID = I.LineID And IA.BinNo = I.BinCode  
  where IA.LineID = $Id
  Group By IA.BinNo) Tbl order by Tbl.BinStatus, Tbl.BinOrder
"""
  
    );
    // result.forEach((element) {
    //   print(element);
    // });
  List<BinOutward> Bins =[];
  for(int i=0;i<result.length;i++){
    Bins.add( BinOutward(allocatedQty: result[i]["AllocatedQty"].toString(), ScannedQty: result[i]["ScannedQty"].toString(), bin: result[i]["BinNo"]));
  }
  return Bins;    
   }
   Future<List<TagCodeOutward>>    tagViewOutward(String Id,String binNo) async {//Future<List<Bin>>
    final Database db = await createDB();
   final List<Map<String, Object?>> result = await db.rawQuery(
      """SELECT * FROM ( SELECT IA.TagCode,IA.ItemCode,IA.ItemName, Sum(Quantity) AllocatedQty, 
      ifnull(Sum(Qty),0) ScannedQty , CASE WHEN Sum(Quantity) = ifnull(Sum(Qty),0) THEN 1 ELSE 0 END TagStatus
      FROM outwardAllocate IA 
      Left Join (select LineId,TagID, Sum(Qty) Qty From outward Group by LineID,TagId) I on IA.LineID = I.LineID And IA.TagID = I.TagID 
      WHERE IA.LineID = "$Id" and IA.BinNo = "$binNo" 
      Group By IA.TagCode,IA.ItemCode,IA.ItemName) TBL
      Order By TagStatus """,
    );
    // result.forEach((element) {
    //   print(element);
    // });
    // print("tagg: "+result.length.toString());
      return List.generate(result.length, (i){
    //    print("resultssss2222: $result");
        return TagCodeOutward(
          allocatedQty: result[i]["AllocatedQty"].toString(),
          ScannedQty: result[i]["ScannedQty"].toString(),
          tagCode:  result[i]["TagCode"].toString(),
          itemCode:  result[i]["ItemCode"].toString(),
          itemName:  result[i]["ItemName"].toString());
      });
    }
  
    Future<void> inserOutwardDetails(String binNo, String tagCode, String lineID,String qty,String dateTime) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT TagID FROM outwardAllocate where BinNo = "$binNo" AND TagCode = "$tagCode" AND LineID ="$lineID" ',
    );
    print("result in DB: $result");

    int? exists = Sqflite.firstIntValue(result);

    var result2= await  db.rawInsert('INSERT INTO outward(LineID,TagID,TagCode,BinCode,Qty,ScanTime) VALUES($lineID,$exists,"$tagCode","$binNo",$qty,"$dateTime")');

print('$result2  INSERT INTO outward(LineID,TagID,TagCode,BinCode,Qty,ScanTime) VALUES($lineID,$exists,"$tagCode","$binNo",$qty,$dateTime)');
  }

    Future<void> deleteOutwardScannedQty(String Id,String binNo) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM outward');

    var id = await db.rawQuery(
      "DELETE FROM outward WHERE LineID='$Id' and BinCode = '$binNo'",
    );
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM outward');
       print("deleted");
  }


  //PickSlip

        Future<int?> isExistspickSlip(String Id, ) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT count(*) cntz FROM pickSlip WHERE LineID = "$Id"  ',
    );
    int? exists = Sqflite.firstIntValue(result);
    print("data: present in DB $exists");
    return exists; //its retur 1 if its present
  }

     Future<void> deletePickSlip(String Id,) async {
     
    final Database db = await createDB();

    var id = await db.rawQuery(
      "DELETE FROM pickSlip WHERE LineID='$Id' ",
    );
   // print("Deletedd id : $id");
  }

     Future insertPickSlip(List<PickSlipDBModel> values) async {
    final Database db = await createDB();
   var data = values.map((e) => e.toMap()).toList();
   var batch = db.batch();
     data.forEach((es) async{
       batch.insert("pickSlip", es);
      });
     batch.commit();
  }

      Future<List<PickSlipDBModel>> getPickSlip(String id) async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery("SELECT * FROM pickSlip WHERE LineID='$id' ");
    // PageState.cst = result;
    // var result = await db.
  //  print("Saved PickSlip: "+result.toList().toString());
  //  print("Saved PickSlip length : "+result.length  .toString());


    return List.generate(result.length, (i) {
      return PickSlipDBModel(
        AppDeviceCode:  result[i]['AppDeviceCode'].toString(),
        AppQty: result[i]['AppQty'].toString(),
        AppScanTime:  result[i]['AppScanTime'].toString(),
        DeviceCode:  result[i]['DeviceCode'].toString(),
        InWardItemId: int.parse(result[i]['InWardItemId'].toString()) , 
        ItemCode:  result[i]['ItemCode'].toString(),
        ItemName:  result[i]['ItemName'].toString(),
        Qty:  result[i]['Qty'].toString(),
        ScanId: int.parse(result[i]['ScanId'].toString()),
        ScanTime: result[i]['ScanTime'].toString(), 
        TagNo: result[i]['TagNo'].toString(),
        bin:  result[i]['Bin'].toString(),
        LineID: int.parse( result[i]['LineID'].toString()),
        status:int.parse( result[i]['Status'].toString()),
        );
    });
  }

      Future<int?> getPickSlipID(String lineID, String tagNo) async {
    final Database db = await createDB();
    final List<Map<String, Object?>> result = await db.rawQuery
    ('''
  SELECT Id cntz FROM pickSlip where LineID = "$lineID" and TagNo = "$tagNo" and AppQty= ""
    ''');
   int? exists = Sqflite.firstIntValue(result);
    print("data: present in DB $exists");
    return exists;


    // return List.generate(result.length, (i) {
    //   return PickSlipDBModel(
    //     AppDeviceCode:  result[i]['AppDeviceCode'].toString(),
    //     AppQty: result[i]['AppQty'].toString(),
    //     AppScanTime:  result[i]['AppScanTime'].toString(),
    //     DeviceCode:  result[i]['DeviceCode'].toString(),
    //     InWardItemId: int.parse(result[i]['InWardItemId'].toString()) , 
    //     ItemCode:  result[i]['ItemCode'].toString(),
    //     ItemName:  result[i]['ItemName'].toString(),
    //     Qty:  result[i]['Qty'].toString(),
    //     ScanId: int.parse(result[i]['ScanId'].toString()),
    //     ScanTime: result[i]['ScanTime'].toString(), 
    //     TagNo: result[i]['TagNo'].toString(),
    //     bin:  result[i]['Bin'].toString(),
    //     LineID: int.parse( result[i]['LineID'].toString()),
    //     status:int.parse( result[i]['Status'].toString()),
    //     );
    // });
  }

  Future<void> updateAppQty(String ID)async{
     final Database db = await createDB();

      final List<Map<String, Object?>> result = await db.rawQuery
    ('''
      UPDATE pickSlip
SET AppQty = "1" WHERE Id = "$ID";
    ''');

  //  print("result:  ${result.toList()}");

  }
  
  //stock audit  table name = stockAuditAllocate

      Future insertStockAlocate(List<StockAllocateData> values, String tableStockAuditAllocate) async {
    final Database db = await createDB();
    var data = values.map((e) => e.toMap()).toList();
     var batch = db.batch();
     data.forEach((es) async{
       batch.insert(tableStockAuditAllocate, es);
      });
     batch.commit();
  }

   Future<int?> isExistsStockAuditAllocate(String Id, String table) async {
    final Database db = await createDB();
    var result = await db.rawQuery(
      'SELECT count(*) cntz FROM $table WHERE LineID = "$Id"  ',
    );
    int? exists = Sqflite.firstIntValue(result);
   // print("data: present in DB $exists");
    return exists; //its retur 1 if its present
  }
  
   Future<void> deleteStockAuditAllocate(String Id,) async {
     
    final Database db = await createDB();
     final List<Map<String, Object?>> result = await db.rawQuery('SELECT * FROM stockAuditAllocate');

    var id = await db.rawQuery(
      "DELETE FROM stockAuditAllocate WHERE LineID='$Id' ",
    );
      final List<Map<String, Object?>> result2 = await db.rawQuery('SELECT * FROM stockAuditAllocate');
  }

  //

   Future<List<BinStockAudit>>   binViewStockAudit(String Id) async {//Future<List<Bin>>
    final Database db = await createDB();
     final List<Map> result = await db.rawQuery(
"""
select * from (
 SELECT IA.BinNo, SUM(Quantity) AllocatedQty, ifnull(Sum(Qty),0) ScannedQty, BinOrder,
 case WHEN SUM(Quantity) = ifnull(Sum(Qty),0) THEN 1 else 0 end BinStatus
  FROM (SELECT LineId,BinNo,BinOrder,Sum(Quantity) Quantity 
  from outwardAllocate
  Group By LineId,BinNo) IA 
  Left Join (SELECT LineId,BinCode,Sum(Qty) Qty 
  from outward 
  Group By LineId,BinCode) I on IA.LineID = I.LineID And IA.BinNo = I.BinCode  
  where IA.LineID = $Id
  Group By IA.BinNo) Tbl order by Tbl.BinStatus, Tbl.BinOrder
"""
  
    );
    // result.forEach((element) {
    //   print(element);
    // });
  List<BinStockAudit> Bins =[];
  for(int i=0;i<result.length;i++){
   // Bins.add( BinStockAudit(allocatedQty: result[i]["AllocatedQty"].toString(), ScannedQty: result[i]["ScannedQty"].toString(), bin: result[i]["BinNo"]));
  }
  return Bins;    
   }
  }


  //  var clientMaps = clients.map((client) => client.toMap()).toList();
  //   final db = await database;
  //   var batch = db.batch();
  //   clientMaps.forEach((clientMap) async {
  //     batch.insert("Client", clientMap);
  //   });
  //   await batch.commit(noResult: true);

