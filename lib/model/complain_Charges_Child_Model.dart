// class ComplainChargesChild {
//   String? CoSrno;
//   String? ItemsName;
//   String? ItemID;
//   String? BrandName;
//   String? BrandID;
//   String? Quantity;
//   String? Rate;
//   String? Disc;
//   String? Amount;
//
//   ComplainChargesChild({
//     this.CoSrno,
//     this.ItemsName,
//     this.ItemID,
//     this.BrandName,
//     this.BrandID,
//     this.Quantity,
//     this.Rate,
//     this.Disc,
//     this.Amount,
//   });
// }
class ChargeItem {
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

  ChargeItem({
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
