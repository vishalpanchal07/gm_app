class GetServiceAssignByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ServiceAssignData>? data;

  GetServiceAssignByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetServiceAssignByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ServiceAssignData>[];
      json['data'].forEach((v) {
        data!.add(ServiceAssignData.fromJson(v));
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
class ServiceAssignData {
  int? serviceId;
  int? userId;
  int? assigneUserId;
  String? assigneDate;
  String? assigneRemarks;
  int? packageId;
  double? packageCharges;
  String? firstName;
  String? solveName;
  String? packageName;
  String? userName;
  String? person;

  ServiceAssignData({
    this.serviceId,
    this.userId,
    this.assigneUserId,
    this.assigneDate,
    this.assigneRemarks,
    this.packageId,
    this.packageCharges,
    this.firstName,
    this.solveName,
    this.packageName,
    this.userName,
    this.person,
  });

  ServiceAssignData.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'];
    userId = json['userId'];
    assigneUserId = json['assigneUserId'];
    assigneDate = json['assigneDate'];
    assigneRemarks = json['assigneRemarks'];
    packageId = json['packageId'];
    packageCharges = (json['packageCharges'] as num?)?.toDouble();
    firstName = json['firstName'];
    solveName = json['solveName'];
    packageName = json['packageName'];
    userName = json['userName'];
    person = json['person'];
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId,
      'userId': userId,
      'assigneUserId': assigneUserId,
      'assigneDate': assigneDate,
      'assigneRemarks': assigneRemarks,
      'packageId': packageId,
      'packageCharges': packageCharges,
      'firstName': firstName,
      'solveName': solveName,
      'packageName': packageName,
      'userName': userName,
      'person': person,
    };
  }
}
