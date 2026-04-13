class GetTermsAndCondByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<TermsAndCondData>? data;

  GetTermsAndCondByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetTermsAndCondByIDModel.fromJson(Map<String, dynamic> json) {
    return GetTermsAndCondByIDModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<TermsAndCondData>.from(
          json['data'].map((x) => TermsAndCondData.fromJson(x)))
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
class TermsAndCondData {
  int? priceTermsAndCondID;
  String? ptcTitalNm;
  List<TermsAndConditionChildModel>? getTandCChild;

  TermsAndCondData({
    this.priceTermsAndCondID,
    this.ptcTitalNm,
    this.getTandCChild,
  });

  factory TermsAndCondData.fromJson(Map<String, dynamic> json) {
    return TermsAndCondData(
      priceTermsAndCondID: json['priceTermsAndCondID'],
      ptcTitalNm: json['ptcTitalNm'],
      getTandCChild: json['getTandCChild'] != null
          ? List<TermsAndConditionChildModel>.from(
          json['getTandCChild']
              .map((x) => TermsAndConditionChildModel.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'priceTermsAndCondID': priceTermsAndCondID,
      'ptcTitalNm': ptcTitalNm,
      'getTandCChild':
      getTandCChild?.map((x) => x.toJson()).toList(),
    };
  }
}
class TermsAndConditionChildModel {
  int? priceTermsAndCondID;
  int? groupNo;
  String? parameterName;
  String? parameterValue;

  TermsAndConditionChildModel({
    this.priceTermsAndCondID,
    this.groupNo,
    this.parameterName,
    this.parameterValue,
  });

  factory TermsAndConditionChildModel.fromJson(Map<String, dynamic> json) {
    return TermsAndConditionChildModel(
      priceTermsAndCondID: json['priceTermsAndCondID'],
      groupNo: json['groupNo'],
      parameterName: json['parameterName'],
      parameterValue: json['parameterValue'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'priceTermsAndCondID': priceTermsAndCondID,
      'groupNo': groupNo,
      'parameterName': parameterName,
      'parameterValue': parameterValue,
    };
  }
}
