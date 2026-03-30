class BinOutData{
final String fromBin;
final int qty;
final int scanID;
final String barcode ;
final String toBin ;
final String deviceCode;
final String scantime ;


  BinOutData({
    required this.qty,
  required this.scanID,
  required this.fromBin,
  required this.barcode,
  required this.toBin,
  required this.deviceCode,
  required this.scantime,
  });

   Map<String, dynamic> tojson() {
  Map<String, dynamic> map = {
       "fromBin":fromBin,
        "toBin": toBin,
        "tagCode": barcode,
        "qty": qty,
        'deviceCode':deviceCode,
        "scanId":scanID,
         "scanTime":scantime,
      };
     return map;
  }
}