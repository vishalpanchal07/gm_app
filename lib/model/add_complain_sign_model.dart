class AddSolveComplainSignModel {
  Data? data;
  String? message;
  int? status;

  AddSolveComplainSignModel({
    this.data,
    this.message,
    this.status,
  });

  AddSolveComplainSignModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (data != null) {
      json['data'] = data!.toJson();
    }
    json['message'] = message;
    json['status'] = status;
    return json;
  }
}

class Data {
  String? masterSignature;
  int? complainId;

  Data({
    this.masterSignature,
    this.complainId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    masterSignature = json['masterSignature'];
    complainId = json['complainId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'masterSignature': masterSignature,
      'complainId': complainId,
    };
  }
}
