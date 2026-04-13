class GetAllServiceTypeModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ServiceTypeData>? data;

  GetAllServiceTypeModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllServiceTypeModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ServiceTypeData>[];
      json['data'].forEach((v) {
        data!.add(ServiceTypeData.fromJson(v));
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
class ServiceTypeData {
  int? serviceTypeId;
  String? serviceTypeName;

  ServiceTypeData({
    this.serviceTypeId,
    this.serviceTypeName,
  });

  ServiceTypeData.fromJson(Map<String, dynamic> json) {
    serviceTypeId = json['serviceTypeId'];
    serviceTypeName = json['serviceTypeName'];
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceTypeId': serviceTypeId,
      'serviceTypeName': serviceTypeName,
    };
  }
}
