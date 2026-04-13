class GetServiceByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  List<dynamic>? errors;
  List<ServiceByIDData>? data;

  GetServiceByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetServiceByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ServiceByIDData>[];
      json['data'].forEach((v) {
        data!.add(ServiceByIDData.fromJson(v));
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
class ServiceByIDData {
  int? serviceId;
  int? serviceNo;
  String? serviceDate;
  String? salesDate;
  int? comId;
  String? companyName;
  int? dealerComId;
  String? dealerCompanyName;
  String? serviceCustomerName;
  int? itemID;
  String? itemName;
  int? brandId;
  String? brandName;
  int? cityId;
  String? cityName;
  String? address;
  String? serialNo;
  String? pincode;
  String? mobileNo;
  int? userId;
  int? financialYear;

  ServiceByIDData({
    this.serviceId,
    this.serviceNo,
    this.serviceDate,
    this.salesDate,
    this.comId,
    this.companyName,
    this.dealerComId,
    this.dealerCompanyName,
    this.serviceCustomerName,
    this.itemID,
    this.itemName,
    this.brandId,
    this.brandName,
    this.cityId,
    this.cityName,
    this.address,
    this.serialNo,
    this.pincode,
    this.mobileNo,
    this.userId,
    this.financialYear,
  });

  ServiceByIDData.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'];
    serviceNo = json['serviceNo'];
    serviceDate = json['serviceDate'];
    salesDate = json['salesDate'];
    comId = json['comId'];
    companyName = json['companyName'];
    dealerComId = json['dealerComId'];
    dealerCompanyName = json['dealerCompanyName'];
    serviceCustomerName = json['serviceCustomerName'];
    itemID = json['itemID'];
    itemName = json['itemName'];
    brandId = json['brandId'];
    brandName = json['brandName'];
    cityId = json['cityId'];
    cityName = json['cityName'];
    address = json['address'];
    serialNo = json['serialNo'];
    pincode = json['pincode'];
    mobileNo = json['mobileNo'];
    userId = json['userId'];
    financialYear = json['financialYear'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['serviceId'] = serviceId;
    data['serviceNo'] = serviceNo;
    data['serviceDate'] = serviceDate;
    data['salesDate'] = salesDate;
    data['comId'] = comId;
    data['companyName'] = companyName;
    data['dealerComId'] = dealerComId;
    data['dealerCompanyName'] = dealerCompanyName;
    data['serviceCustomerName'] = serviceCustomerName;
    data['itemID'] = itemID;
    data['itemName'] = itemName;
    data['brandId'] = brandId;
    data['brandName'] = brandName;
    data['cityId'] = cityId;
    data['cityName'] = cityName;
    data['address'] = address;
    data['serialNo'] = serialNo;
    data['pincode'] = pincode;
    data['mobileNo'] = mobileNo;
    data['userId'] = userId;
    data['financialYear'] = financialYear;
    return data;
  }
}