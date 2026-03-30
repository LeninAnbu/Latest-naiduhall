// ignore_for_file: file_names

const String tablePickSlip = "pickSlip";

class PickSlipTable {
  static const String lineID = "LineID";
  static const String InWardItemId = "InWardItemId";
  static const String bin = "Bin";
  static const String Qty = "Qty";
  static const String ScanId = "ScanId";
  static const String ScanTime = "ScanTime";
  static const String DeviceCode = "DeviceCode";
  static const String AppQty = "AppQty";
  static const String AppDeviceCode = "AppDeviceCode";
  static const String AppScanTime = "AppScanTime";
  static const String ItemCode = "ItemCode";
  static const String ItemName = "ItemName";
  static const String TagNo = "TagNo";
  static const String status = "Status";

}

class PickSlipDBModel {
  PickSlipDBModel(
      {required this.AppDeviceCode,
      required this.AppQty,
      required this.AppScanTime,
      required this.DeviceCode,
      required this.InWardItemId,
      required this.ItemCode,
      required this.ItemName,
      required this.Qty,
      required this.ScanId,
      required this.ScanTime,
      required this.TagNo,
      required this.bin,
      required this.LineID,
      required this.status
      });
  int InWardItemId;
  int LineID;
  int status;
  String bin;
  String Qty;
  int ScanId;
  String ScanTime;
  String DeviceCode;
  String? AppQty;
  String? AppDeviceCode;
  String? AppScanTime;
  String ItemCode;
  String? ItemName;
  String? TagNo;

  Map<String, Object?> toMap() => {
        PickSlipTable.AppDeviceCode: AppDeviceCode,
        PickSlipTable.lineID: LineID,
        PickSlipTable.AppQty: AppQty,
        PickSlipTable.AppScanTime: AppScanTime,
        PickSlipTable.DeviceCode: DeviceCode,
        PickSlipTable.InWardItemId: InWardItemId,
        PickSlipTable.ItemCode: ItemCode,
        PickSlipTable.ItemName: ItemName,
        PickSlipTable.Qty: Qty,
        PickSlipTable.ScanId: ScanId,
        PickSlipTable.ScanTime: ScanTime,
        PickSlipTable.TagNo: TagNo,
        PickSlipTable.bin: bin,
        PickSlipTable.status:status
      };
}
