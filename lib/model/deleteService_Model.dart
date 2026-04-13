class DeleteServiceModel {
  dynamic data;
  String? message;
  int? status;

  DeleteServiceModel({
    this.data,
    this.message,
    this.status,
  });

  DeleteServiceModel.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'message': message,
      'status': status,
    };
  }
}
