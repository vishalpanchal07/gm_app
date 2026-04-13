class ServiceChargeItem {
  String srNo;
  String itemId;
  String itemName;
  String brandId;
  String brandName;
  double qty;
  double rate;
  double discount;
  double amount;
  double cgst;
  double sgst;
  double igst;
  double netAmount;

  ServiceChargeItem({
    required this.srNo,
    required this.itemId,
    required this.itemName,
    required this.brandId,
    required this.brandName,
    required this.qty,
    required this.rate,
    required this.discount,
    required this.amount,
    required this.cgst,
    required this.sgst,
    required this.igst,
    required this.netAmount,
  });
}
class ServiceAssignItem {
  int srNo;
  String blockName;
  String description;
  double amount;

  ServiceAssignItem({
    required this.srNo,
    required this.blockName,
    required this.description,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
    "ServiceBlock": blockName,
    "ServiceDescription": description,
    "Amount": amount,
  };
}
