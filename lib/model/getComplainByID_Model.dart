class GetComplainByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ComplainByIDData>? data;

  GetComplainByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetComplainByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ComplainByIDData>[];
      json['data'].forEach((v) {
        data!.add(ComplainByIDData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['pageNumber'] = pageNumber;
    dataMap['pageSize'] = pageSize;
    dataMap['succeeded'] = succeeded;
    dataMap['message'] = message;
    dataMap['status'] = status;
    dataMap['errors'] = errors;

    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }

    return dataMap;
  }
}
class ComplainByIDData {
  int? complainId;
  int? complainNo;
  int? serviceId;
  String? complainDate;
  String? customerName;
  int? itemID;
  String? itemName;
  String? address;
  String? serialNo;
  String? mobileNo;
  int? financialYear;
  String? otherProblem;
  String? remarks;

  ComplainByIDData({
    this.complainId,
    this.complainNo,
    this.serviceId,
    this.complainDate,
    this.customerName,
    this.itemID,
    this.itemName,
    this.address,
    this.serialNo,
    this.mobileNo,
    this.financialYear,
    this.otherProblem,
    this.remarks,
  });

  ComplainByIDData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    complainNo = json['complainNo'];
    serviceId = json['serviceId'];
    complainDate = json['complainDate'];
    customerName = json['customerName'];
    itemID = json['itemID'];
    itemName = json['itemName'];
    address = json['address'];
    serialNo = json['serialNo'];
    mobileNo = json['mobileNo'];
    financialYear = json['financialYear'];
    otherProblem = json['otherProblem'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['complainId'] = complainId;
    data['complainNo'] = complainNo;
    data['serviceId'] = serviceId;
    data['complainDate'] = complainDate;
    data['customerName'] = customerName;
    data['itemID'] = itemID;
    data['itemName'] = itemName;
    data['address'] = address;
    data['serialNo'] = serialNo;
    data['mobileNo'] = mobileNo;
    data['financialYear'] = financialYear;
    data['otherProblem'] = otherProblem;
    data['remarks'] = remarks;
    return data;
  }
}