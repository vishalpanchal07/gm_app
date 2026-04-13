class AddAssignModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AssignData>? data;

  AddAssignModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddAssignModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <AssignData>[];
      json['data'].forEach((v) {
        data!.add(AssignData.fromJson(v));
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

class AssignData {
  int? complainId;
  int? returnValue;

  AssignData({this.complainId, this.returnValue});

  AssignData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    returnValue = json['returnValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['complainId'] = complainId;
    map['returnValue'] = returnValue;
    return map;
  }
}
