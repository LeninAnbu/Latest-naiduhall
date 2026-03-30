class TagCode{
   String allocatedQty;
   String tagCode;
  String ScannedQty;
  String itemCode;
  String itemName;

  TagCode({
    required this.allocatedQty,
    required this.ScannedQty,
    required this.tagCode,
    required this.itemCode,
    required this.itemName
  });
  
}

class TagID{
  String? tagid;

  TagID({
    required this.tagid
  });
}