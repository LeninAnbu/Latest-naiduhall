class BinStockAudit{
final int auditID;
final int qty;
final int scanID;
final String barcode ;
final String bincode ;
final String deviceCode;
final String scantime ;


  BinStockAudit({
    required this.qty,
  required this.scanID,
  required this.auditID,
  required this.barcode,
  required this.bincode,
  required this.deviceCode,
  required this.scantime,
  });

   Map<String, dynamic> tojson() {
  Map<String, dynamic> map = {
       "Audit_Id":auditID,
        "Bin": bincode,
        "TagCode": barcode,
        "Qty": qty,
        'DeviceCode':deviceCode,
        "ScanTime":scantime,
         "ScanID":scanID,
      };
     return map;
  }
}