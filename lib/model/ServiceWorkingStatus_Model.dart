class ServiceWorkingStatusModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ServiceWorkingData>? data;

  ServiceWorkingStatusModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  ServiceWorkingStatusModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ServiceWorkingData>[];
      json['data'].forEach((v) {
        data!.add(ServiceWorkingData.fromJson(v));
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

class ServiceWorkingData {
  bool? workingflg;

  ServiceWorkingData({this.workingflg});

  ServiceWorkingData.fromJson(Map<String, dynamic> json) {
    workingflg = json['workingflg'];
  }

  Map<String, dynamic> toJson() {
    return {
      'workingflg': workingflg,
    };
  }
}
