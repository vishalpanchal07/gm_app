class GetServiceDataBySerialNoModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<Data>? data;

  GetServiceDataBySerialNoModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetServiceDataBySerialNoModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> dataMap = {};
    dataMap['pageNumber'] = this.pageNumber;
    dataMap['pageSize'] = this.pageSize;
    dataMap['succeeded'] = this.succeeded;
    dataMap['message'] = this.message;
    dataMap['status'] = this.status;
    dataMap['errors'] = this.errors;

    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }

    return dataMap;
  }
}

class Data {
  String? serviceCustomerName;
  String? mobileNo;
  String? itemName;
  String? address;
  int? itemID;
  int? serviceId;

  Data({
    this.serviceCustomerName,
    this.mobileNo,
    this.itemName,
    this.address,
    this.itemID,
    this.serviceId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    serviceCustomerName = json['serviceCustomerName'];
    mobileNo = json['mobileNo'];
    itemName = json['itemName'];
    address = json['address'];
    itemID = json['itemID'];
    serviceId = json['serviceId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['serviceCustomerName'] = this.serviceCustomerName;
    data['mobileNo'] = this.mobileNo;
    data['itemName'] = this.itemName;
    data['address'] = this.address;
    data['itemID'] = this.itemID;
    data['serviceId'] = this.serviceId;
    return data;
  }
}