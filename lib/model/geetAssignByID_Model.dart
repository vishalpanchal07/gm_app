class GetAssignByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AssignData>? data;

  GetAssignByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAssignByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <AssignData>[];
      json['data'].forEach((v) {
        data!.add(AssignData.fromJson(v));
      });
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
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class AssignData {
  int? complainId;
  int? assignUserId;
  String? assigneDate;
  String? assigneRemarks;
  int? packageId;
  double? packageCharges;
  String? firstName;
  String? solveName;
  String? packageName;
  String? purchaseDate;

  AssignData({
    this.complainId,
    this.assignUserId,
    this.assigneDate,
    this.assigneRemarks,
    this.packageId,
    this.packageCharges,
    this.firstName,
    this.solveName,
    this.packageName,
    this.purchaseDate,
  });

  AssignData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    assignUserId = json['assignUserId'];
    assigneDate = json['assigneDate'];
    assigneRemarks = json['assigneRemarks'];
    packageId = json['packageId'];

    packageCharges = json['packageCharges'] != null
        ? double.tryParse(json['packageCharges'].toString())
        : 0.0;

    firstName = json['firstName'];
    solveName = json['solveName'];
    packageName = json['packageName'];
    purchaseDate = json['purchaseDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['complainId'] = complainId;
    map['assignUserId'] = assignUserId;
    map['assigneDate'] = assigneDate;
    map['assigneRemarks'] = assigneRemarks;
    map['packageId'] = packageId;
    map['packageCharges'] = packageCharges;
    map['firstName'] = firstName;
    map['solveName'] = solveName;
    map['packageName'] = packageName;
    map['purchaseDate'] = purchaseDate;

    return map;
  }
}
