class ServiceimgUploadModel {
  ServiceimgUploadData? data;
  String? message;
  int? status;

  ServiceimgUploadModel({
    this.data,
    this.message,
    this.status,
  });

  ServiceimgUploadModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? ServiceimgUploadData.fromJson(json['data'])
        : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'message': message,
      'status': status,
    };
  }
}

class ServiceimgUploadData {
  String? masterImage;
  int? serviceId;

  ServiceimgUploadData({
    this.masterImage,
    this.serviceId,
  });

  ServiceimgUploadData.fromJson(Map<String, dynamic> json) {
    masterImage = json['masterImage'];
    serviceId = json['serviceId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'masterImage': masterImage,
      'serviceId': serviceId,
    };
  }
}
