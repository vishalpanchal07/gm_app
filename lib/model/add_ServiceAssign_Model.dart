class AddServiceAssignModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddServiceAssignData>? data;

  AddServiceAssignModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddServiceAssignModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <AddServiceAssignData>[];
      json['data'].forEach((v) {
        data!.add(AddServiceAssignData.fromJson(v));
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

class AddServiceAssignData {
  int? serviceId;
  int? returnValue;

  AddServiceAssignData({
    this.serviceId,
    this.returnValue,
  });

  AddServiceAssignData.fromJson(Map<String, dynamic> json) {
    serviceId = json['serviceId'];
    returnValue = json['returnValue'];
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId,
      'returnValue': returnValue,
    };
  }
}
