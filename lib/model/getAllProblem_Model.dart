class GetAllProblemModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ProblemData>? data;

  GetAllProblemModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllProblemModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ProblemData>[];
      json['data'].forEach((v) {
        data!.add(ProblemData.fromJson(v));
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
class ProblemData {
  int? pbId;
  String? otherProblem;

  ProblemData({
    this.pbId,
    this.otherProblem,
  });

  ProblemData.fromJson(Map<String, dynamic> json) {
    pbId = json['pbId'];
    otherProblem = json['otherProblem'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['pbId'] = pbId;
    data['otherProblem'] = otherProblem;
    return data;
  }
}