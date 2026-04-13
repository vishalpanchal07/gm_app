// class AddUserProfileImageModel {
//   String? message;
//   int? status;
//
//   AddUserProfileImageModel({this.message, this.status});
//
//   AddUserProfileImageModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'] ?? "";
//     status = json['status'] ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     return data;
//   }
// }
class AddUserProfileImageModel {
  AddUserProfileImageData? data;
  String? message;
  int? status;

  AddUserProfileImageModel({this.data, this.message, this.status});

  AddUserProfileImageModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? AddUserProfileImageData.fromJson(json['data'])
        : null;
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

class AddUserProfileImageData {
  String? profileImage;
  int? userID;

  AddUserProfileImageData({this.profileImage, this.userID});

  AddUserProfileImageData.fromJson(Map<String, dynamic> json) {
    profileImage = json['profileImage'];
    userID = json['userID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['profileImage'] = profileImage;
    data['userID'] = userID;
    return data;
  }
}
