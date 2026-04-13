class GetSerialNosModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<GetSerialData>? data;

  GetSerialNosModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetSerialNosModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <GetSerialData>[];
      json['data'].forEach((v) {
        data!.add(GetSerialData.fromJson(v));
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

class GetSerialData {
  int? contractPrefixChildId;
  int? srNo;
  int? contractId;
  int? contractChildId;
  String? machineSrNo;
  String? startDate;
  String? endDate;

  GetSerialData({
    this.contractPrefixChildId,
    this.srNo,
    this.contractId,
    this.contractChildId,
    this.machineSrNo,
    this.startDate,
    this.endDate,
  });

  GetSerialData.fromJson(Map<String, dynamic> json) {
    contractPrefixChildId = json['contractPrefixChildId'];
    srNo = json['srNo'];
    contractId = json['contractId'];
    contractChildId = json['contractChildId'];
    machineSrNo = json['machineSrNo'];
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['contractPrefixChildId'] = contractPrefixChildId;
    data['srNo'] = srNo;
    data['contractId'] = contractId;
    data['contractChildId'] = contractChildId;
    data['machineSrNo'] = machineSrNo;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    return data;
  }
}