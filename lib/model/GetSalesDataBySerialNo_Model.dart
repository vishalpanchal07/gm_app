class GetSalesDataBySerialNoModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<Data>? data;

  GetSalesDataBySerialNoModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetSalesDataBySerialNoModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['pageNumber'] = pageNumber;
    map['pageSize'] = pageSize;
    map['succeeded'] = succeeded;
    map['message'] = message;
    map['status'] = status;
    map['errors'] = errors;

    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }

    return map;
  }
}
class Data {
  int? comId;
  String? companyName;
  dynamic dealerComId;
  String? dealerCompanyName;
  String? itemName;
  int? itemID;
  int? brandId;
  String? brandName;
  String? salesDate;

  Data({
    this.comId,
    this.companyName,
    this.dealerComId,
    this.dealerCompanyName,
    this.itemName,
    this.itemID,
    this.brandId,
    this.brandName,
    this.salesDate,
  });

  Data.fromJson(Map<String, dynamic> json) {
    comId = json['comId'];
    companyName = json['companyName'];
    dealerComId = json['dealerComId'];
    dealerCompanyName = json['dealerCompanyName'];
    itemName = json['itemName'];
    itemID = json['itemID'];
    brandId = json['brandId'];
    brandName = json['brandName'];
    salesDate = json['salesDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['comId'] = comId;
    map['companyName'] = companyName;
    map['dealerComId'] = dealerComId;
    map['dealerCompanyName'] = dealerCompanyName;
    map['itemName'] = itemName;
    map['itemID'] = itemID;
    map['brandId'] = brandId;
    map['brandName'] = brandName;
    map['salesDate'] = salesDate;

    return map;
  }
}