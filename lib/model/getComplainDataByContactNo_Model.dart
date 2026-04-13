class GetComplainDataByContactNoModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ComplainData>? data;

  GetComplainDataByContactNoModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetComplainDataByContactNoModel.fromJson(Map<String, dynamic> json) {
    return GetComplainDataByContactNoModel(
      pageNumber: json["pageNumber"],
      pageSize: json["pageSize"],
      succeeded: json["succeeded"],
      message: json["message"],
      status: json["status"],
      errors: json["errors"],
      data: json["data"] == null
          ? []
          : List<ComplainData>.from(
          json["data"].map((x) => ComplainData.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
    "pageNumber": pageNumber,
    "pageSize": pageSize,
    "succeeded": succeeded,
    "message": message,
    "status": status,
    "errors": errors,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class ComplainData {
  int? comId;
  String? companyName;
  String? cmpAddress;
  String? contactNo;
  String? contactName;
  String? purchaseDate;
  int? totalBlock;
  String? defaultContactName;
  String? defaultContactNo;

  ComplainData({
    this.comId,
    this.companyName,
    this.cmpAddress,
    this.contactNo,
    this.contactName,
    this.purchaseDate,
    this.totalBlock,
    this.defaultContactName,
    this.defaultContactNo,
  });

  factory ComplainData.fromJson(Map<String, dynamic> json) {
    return ComplainData(
      comId: json["comId"],
      companyName: json["companyName"],
      cmpAddress: json["cmpAddress"],
      contactNo: json["contactNo"],
      contactName: json["contactName"],
      purchaseDate: json["purchaseDate"],
      totalBlock: json["totalBlock"],
      defaultContactName: json["defaultContactName"],
      defaultContactNo: json["defaultContactNo"],
    );
  }

  Map<String, dynamic> toJson() => {
    "comId": comId,
    "companyName": companyName,
    "cmpAddress": cmpAddress,
    "contactNo": contactNo,
    "contactName": contactName,
    "purchaseDate": purchaseDate,
    "totalBlock": totalBlock,
    "defaultContactName": defaultContactName,
    "defaultContactNo": defaultContactNo,
  };
}
