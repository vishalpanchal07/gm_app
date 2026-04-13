class DeleteContractModel {
  String? message;
  int? status;

  DeleteContractModel({
    this.message,
    this.status,
  });

  factory DeleteContractModel.fromJson(Map<String, dynamic> json) {
    return DeleteContractModel(
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
    };
  }
}
