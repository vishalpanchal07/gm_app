class GetAllComplainTypeModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ComplainTypeData>? data;

  GetAllComplainTypeModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllComplainTypeModel.fromJson(Map<String, dynamic> json) {
    return GetAllComplainTypeModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<ComplainTypeData>.from(
          json['data'].map((x) => ComplainTypeData.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'succeeded': succeeded,
      'message': message,
      'status': status,
      'errors': errors,
      'data': data != null
          ? List<dynamic>.from(data!.map((x) => x.toJson()))
          : null,
    };
  }
}

class ComplainTypeData {
  int? complainTypeId;
  String? complainTypeName;

  ComplainTypeData({
    this.complainTypeId,
    this.complainTypeName,
  });

  factory ComplainTypeData.fromJson(Map<String, dynamic> json) {
    return ComplainTypeData(
      complainTypeId: json['complainTypeId'],
      complainTypeName: json['complainTypeName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'complainTypeId': complainTypeId,
      'complainTypeName': complainTypeName,
    };
  }
}
