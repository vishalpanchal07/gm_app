class ServiceSignatureUploadModel {
  ServiceSignatureUploadData? data;
  String? message;
  int? status;

  ServiceSignatureUploadModel({
    this.data,
    this.message,
    this.status,
  });

  ServiceSignatureUploadModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? ServiceSignatureUploadData.fromJson(json['data'])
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

class ServiceSignatureUploadData {
  String? masterSignature;
  int? serviceId;

  ServiceSignatureUploadData({
    this.masterSignature,
    this.serviceId,
  });

  ServiceSignatureUploadData.fromJson(Map<String, dynamic> json) {
    masterSignature = json['masterSignature'];
    serviceId = json['serviceId'];
  }

  Map<String, dynamic> toJson() {
    return {
      'masterSignature': masterSignature,
      'serviceId': serviceId,
    };
  }
}
