class GetAllTermsAndCondModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TermsAndCondListData>? data;

  GetAllTermsAndCondModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetAllTermsAndCondModel.fromJson(Map<String, dynamic> json) {
    return GetAllTermsAndCondModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<TermsAndCondListData>.from(
          json['data'].map((x) => TermsAndCondListData.fromJson(x)))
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
class TermsAndCondListData {
  int? priceTermsAndCondID;
  String? ptcTitalNm;

  TermsAndCondListData({
    this.priceTermsAndCondID,
    this.ptcTitalNm,
  });

  factory TermsAndCondListData.fromJson(Map<String, dynamic> json) {
    return TermsAndCondListData(
      priceTermsAndCondID: json['priceTermsAndCondID'],
      ptcTitalNm: json['ptcTitalNm'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'priceTermsAndCondID': priceTermsAndCondID,
      'ptcTitalNm': ptcTitalNm,
    };
  }
}
