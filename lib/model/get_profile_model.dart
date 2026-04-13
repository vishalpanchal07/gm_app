
class GetProfileModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<Data>? data;

  GetProfileModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
  int? userID;
  String? firstName;
  String? lastName;
  String? mobileNo;
  String? image;
  String? email;

  Data({
    this.userID,
    this.firstName,
    this.lastName,
    this.mobileNo,
    this.image,
    this.email,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    firstName = json['firstName'] ?? '';
    lastName = json['lastName'] ?? '';
    mobileNo = json['mobileNo'] ?? '';
    image = json['image'] ?? '';
    email = json['email'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['userID'] = userID;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['mobileNo'] = mobileNo;

    map['image'] = image;
    map['email'] = email;
    return map;
  }
}
