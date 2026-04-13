class GetAllServiceRegistrationModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  List<dynamic>? errors;
  List<ServiceData>? data;

  GetAllServiceRegistrationModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllServiceRegistrationModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ServiceData>[];
      json['data'].forEach((v) {
        data!.add(ServiceData.fromJson(v));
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

class ServiceData {
  int? serviceId;
  int? serviceNo;
  String? serviceDate;
  String? salesDate;
  String? serialNo;
  int? comId;
  String? companyName;
  String? address;
  String? serviceCustomerName;
  String? mobileNo;
  int? financialYear;
  String? crby;

  ServiceData({
    this.serviceId,
    this.serviceNo,
    this.serviceDate,
    this.salesDate,
    this.serialNo,
    this.comId,
    this.companyName,
    this.address,
    this.serviceCustomerName,
    this.mobileNo,
    this.financialYear,
    this.crby,
  });

  ServiceData.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'];
    serviceNo = json['serviceNo'];
    serviceDate = json['serviceDate'];
    salesDate = json['salesDate'];
    serialNo = json['serialNo'];
    comId = json['comId'];
    companyName = json['companyName'];
    address = json['address'];
    serviceCustomerName = json['serviceCustomerName'];
    mobileNo = json['mobileNo'];
    financialYear = json['financialYear'];
    crby = json['crby'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['serviceId'] = serviceId;
    data['serviceNo'] = serviceNo;
    data['serviceDate'] = serviceDate;
    data['salesDate'] = salesDate;
    data['serialNo'] = serialNo;
    data['comId'] = comId;
    data['companyName'] = companyName;
    data['address'] = address;
    data['serviceCustomerName'] = serviceCustomerName;
    data['mobileNo'] = mobileNo;
    data['financialYear'] = financialYear;
    data['crby'] = crby;
    return data;
  }
}