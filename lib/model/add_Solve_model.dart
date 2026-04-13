class AddSolveModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddSolveData>? data;

  AddSolveModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddSolveModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <AddSolveData>[];
      json['data'].forEach((v) {
        data!.add(AddSolveData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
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
class AddSolveData {
  int? complainId;
  String? message;

  AddSolveData({
    this.complainId,
    this.message,
  });

  AddSolveData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    return {
      'complainId': complainId,
      'message': message,
    };
  }
}
