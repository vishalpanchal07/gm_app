class GetCompanyByBitListModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CompanyData>? data;

  GetCompanyByBitListModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetCompanyByBitListModel.fromJson(Map<String, dynamic> json) {
    return GetCompanyByBitListModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<CompanyData>.from(json['data'].map((x) => CompanyData.fromJson(x)))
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
      'data': data != null ? data!.map((x) => x.toJson()).toList() : [],
    };
  }
}

class CompanyData {
  int? comId;
  String? companyName;
  String? ledgerType;
  int? totalCount;
  bool? isVisitedToday;
  int? visitEntryID;

  CompanyData({
    this.comId,
    this.companyName,
    this.ledgerType,
    this.totalCount,
    this.isVisitedToday,
    this.visitEntryID,
  });

  factory CompanyData.fromJson(Map<String, dynamic> json) {
    return CompanyData(
      comId: json['comId'],
      companyName: json['companyName'],
      ledgerType: json['ledgerType'],
      totalCount: json['totalCount'],
      isVisitedToday: json['isVisitedToday'],
      visitEntryID: json['visitEntryID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'comId': comId,
      'companyName': companyName,
      'ledgerType': ledgerType,
      'totalCount': totalCount,
      'isVisitedToday': isVisitedToday,
      'visitEntryID': visitEntryID,
    };
  }
}
