class InwardScan{
  int id;
  int lineID;
  String tagCode;
  String BinCode;
  String tagID;
  String dateTime;
  String deviceCode;
  int Qty;
  //
   String? appDateTime;
  String ?appDeviceCode;
  int ?appQty;
  InwardScan({
    required this.id,
    required this.BinCode,
    required this.Qty,
    required this.lineID,
    required this.tagCode,
    required this.tagID,
    required this.dateTime,
    required this.deviceCode,
    this.appDateTime,
    this.appDeviceCode,
    this.appQty
  });

   Map<String, dynamic> tojson() {
  Map<String, dynamic> map = {
        "ScanId":id,
        "inwardItemId": tagID,
        "bin": BinCode,
        "quantity": Qty.toString(),
        'Scantime':dateTime,
        "DeviceCode":deviceCode
      };
     return map;
  }

    Map<String, dynamic> toJsonAuthorize() {
  Map<String, dynamic> map = {
        "ScanId":id,
        "inwardItemId": tagID,
        "bin": BinCode,
        "quantity": Qty.toString(),
        'Scantime':dateTime,
        "DeviceCode":deviceCode,
        "AppQty":appQty.toString(),
        "AppDeviceCode":appDeviceCode,
        "AppScanTime":appDateTime
      };
     return map;
  }
}