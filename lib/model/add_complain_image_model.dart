class AddSolveComplainImageModel {
  Data? data;
  String? message;
  int? status;

  AddSolveComplainImageModel({
    this.data,
    this.message,
    this.status,
  });

  AddSolveComplainImageModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class Data {
  String? masterImage;
  int? complainId;

  Data({
    this.masterImage,
    this.complainId,
  });

  Data.fromJson(Map<String, dynamic> json) {
    masterImage = json['masterImage'];
    complainId = json['complainId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'masterImage': masterImage,
      'complainId': complainId,
    };
  }
}
