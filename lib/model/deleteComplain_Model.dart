class DeleteComplainModel {
  String? message;
  int? status;

  DeleteComplainModel({
    this.message,
    this.status,
  });

  factory DeleteComplainModel.fromJson(Map<String, dynamic> json) {
    return DeleteComplainModel(
      message: json["message"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
    "message": message,
    "status": status,
  };
}
