// class AddFollowUpModel {
//   List<Data>? data;
//   String? message;
//   int? status;
//
//   AddFollowUpModel({this.data, this.message, this.status});
//
//   AddFollowUpModel.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     message = json['message'];
//     status = json['status'];
//   }
// }
//
// class Data {
//   String? visitFollowupID;
//   String? visitid;
//
//   Data({this.visitFollowupID, this.visitid});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     visitFollowupID = json['VisitFollowupID'];
//     visitid = json['VisitEntryID'];
//   }
// }
class AddFollowUpModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddFollowUpData>? data;

  AddFollowUpModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory AddFollowUpModel.fromJson(Map<String, dynamic> json) {
    return AddFollowUpModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] != null
          ? List<AddFollowUpData>.from(
          json['data'].map((x) => AddFollowUpData.fromJson(x)))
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

class AddFollowUpData {
  int? visitEntryID;
  int? visitFollowupID;

  AddFollowUpData({
    this.visitEntryID,
    this.visitFollowupID,
  });

  factory AddFollowUpData.fromJson(Map<String, dynamic> json) {
    return AddFollowUpData(
      visitEntryID: json['visitEntryID'],
      visitFollowupID: json['visitFollowupID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'visitEntryID': visitEntryID,
      'visitFollowupID': visitFollowupID,
    };
  }
}
