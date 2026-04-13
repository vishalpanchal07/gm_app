class AddComplainModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ComplainData>? data;

  AddComplainModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddComplainModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = List<ComplainData>.from(
        json['data'].map((x) => ComplainData.fromJson(x)),
      );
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
      map['data'] = data!.map((x) => x.toJson()).toList();
    }
    return map;
  }
}
class ComplainData {
  int? complainId;
  int? returnValue;

  ComplainData({
    this.complainId,
    this.returnValue,
  });

  ComplainData.fromJson(Map<String, dynamic> json) {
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
