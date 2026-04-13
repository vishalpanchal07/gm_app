class AddSerialNosModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<AddSerialData>? data;

  AddSerialNosModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  AddSerialNosModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <AddSerialData>[];
      json['data'].forEach((v) {
        data!.add(AddSerialData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['pageNumber'] = pageNumber;
    data['pageSize'] = pageSize;
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class AddSerialData {
  int? contractPrefixChildId;
  int? returnValue;

  AddSerialData({
    this.contractPrefixChildId,
    this.returnValue,
  });

  AddSerialData.fromJson(Map<String, dynamic> json) {
    contractPrefixChildId = json['contractPrefixChildId'];
    returnValue = json['returnValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['contractPrefixChildId'] = contractPrefixChildId;
    data['returnValue'] = returnValue;
    return data;
  }
}