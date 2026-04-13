class GetAllCompanyModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<CompanyData>? data;

  GetAllCompanyModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllCompanyModel.fromJson(Map<String, dynamic> json) {
    return GetAllCompanyModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<CompanyData>.from(
          json['data'].map((x) => CompanyData.fromJson(x)))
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

class CompanyData {
  int? comId;
  String? companyName;
  String? cmpAddress;
  String? contactNo;
  String? defaultContactName;
  String? defaultContactNo;

  CompanyData({
    this.comId,
    this.companyName,
    this.cmpAddress,
    this.contactNo,
    this.defaultContactName,
    this.defaultContactNo,
  });

  factory CompanyData.fromJson(Map<String, dynamic> json) {
    return CompanyData(
      comId: json['comId'],
      companyName: json['companyName'],
      cmpAddress: json['cmpAddress'],
      contactNo: json['contactNo'],
      defaultContactName: json['defaultContactName'] ?? "",
      defaultContactNo: json['defaultContactNo'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'comId': comId,
      'companyName': companyName,
      'cmpAddress': cmpAddress,
      'contactNo': contactNo,
      'defaultContactName': defaultContactName,
      'defaultContactNo': defaultContactNo,
    };
  }
}
