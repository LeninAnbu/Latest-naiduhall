// ignore_for_file: file_names
const String tableStockAuditAllocate = "stockAuditInsert";
class StockAllocateTable{
 static const String auditID = "AuditID";
 static const String binCode = "BinCode";
 static const String barCode = "BarCode";
 static const String Qty = "Qty";
 static const String deviceCode = "DeviceCode";
 static const String scanTime = "ScanTime";
 static const String scanID = "ScanID";
}
class StockAllocateData{
StockAllocateData({
  required this.qty,
  required this.scanID,
  required this.auditID,
  required this.barcode,
  required this.bincode,
  required this.deviceCode,
  required this.scantime,
});
final int auditID;
final int qty;
final int scanID;
final String barcode ;
final String bincode ;
final String deviceCode;
final String scantime ;


Map<String , Object?> toMap()=>{
  StockAllocateTable.auditID:auditID,
  StockAllocateTable.binCode:bincode,
  StockAllocateTable.barCode:barcode,
  StockAllocateTable.Qty:qty,
  StockAllocateTable.deviceCode:deviceCode,
  StockAllocateTable.scanTime:scantime,
  StockAllocateTable.scanID:scanID,
};
}

const String tableNetworkMonitor = "NetworkMonitor";
class NetworkMonitorTable{
 static const String dateTime = "DateTime";
 static const String timeMS = "TimeMS";
}

class NetworkMonitorData{
NetworkMonitorData({
  required this.dateTime,
  required this.timeMS,
});
final String dateTime ;
final String timeMS ;
Map<String , Object?> toMap()=>{
  NetworkMonitorTable.dateTime:dateTime,
  NetworkMonitorTable.timeMS:timeMS,
};
}