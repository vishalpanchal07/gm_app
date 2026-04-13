class WorkingStatusModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<WorkingStatusData>? data;

  WorkingStatusModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory WorkingStatusModel.fromJson(Map<String, dynamic> json) {
    return WorkingStatusModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<WorkingStatusData>.from(
        json['data'].map((x) => WorkingStatusData.fromJson(x)),
      )
          : [],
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
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}
class WorkingStatusData {
  bool? workingflg;

  WorkingStatusData({this.workingflg});

  factory WorkingStatusData.fromJson(Map<String, dynamic> json) {
    return WorkingStatusData(
      workingflg: json['workingflg'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'workingflg': workingflg,
    };
  }
}
