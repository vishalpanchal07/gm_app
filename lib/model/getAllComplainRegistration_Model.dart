class GetAllComplainRegistrationModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ComplainData>? data;

  GetAllComplainRegistrationModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllComplainRegistrationModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <ComplainData>[];
      json['data'].forEach((v) {
        data!.add(ComplainData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['pageNumber'] = pageNumber;
    dataMap['pageSize'] = pageSize;
    dataMap['succeeded'] = succeeded;
    dataMap['message'] = message;
    dataMap['status'] = status;
    dataMap['errors'] = errors;

    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }

    return dataMap;
  }
}
class ComplainData {
  int? complainId;
  int? complainNo;
  String? complainDate;
  String? mobileNo;
  String? customerName;
  String? address;
  String? crby;
  int? status;
  String? otherProblem;
  int? assignUserId;
  String? solveDate;
  String? remarks;
  String? complainChargeRemarks;
  int? solveId;
  String? assigneDate;
  String? assigneRemarks;
  String? itemName;
  int? itemID;
  int? packageId;
  double? packageCharges;
  String? assignName;
  String? assignMobileNoName;
  String? solveName;
  String? packageName;
  String? endTime;
  String? startTime;
  String? duration;
  String? serialNo;
  bool? workingStatus;

  ComplainData({
    this.complainId,
    this.complainNo,
    this.complainDate,
    this.mobileNo,
    this.customerName,
    this.address,
    this.crby,
    this.status,
    this.otherProblem,
    this.assignUserId,
    this.solveDate,
    this.remarks,
    this.complainChargeRemarks,
    this.solveId,
    this.assigneDate,
    this.assigneRemarks,
    this.itemName,
    this.itemID,
    this.packageId,
    this.packageCharges,
    this.assignName,
    this.assignMobileNoName,
    this.solveName,
    this.packageName,
    this.endTime,
    this.startTime,
    this.duration,
    this.serialNo,
    this.workingStatus,
  });

  ComplainData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    complainNo = json['complainNo'];
    complainDate = json['complainDate'];
    mobileNo = json['mobileNo'];
    customerName = json['customerName'];
    address = json['address'];
    crby = json['crby'];
    status = json['status'];
    otherProblem = json['otherProblem'];
    assignUserId = json['assignUserId'];
    solveDate = json['solveDate'];
    remarks = json['remarks'];
    complainChargeRemarks = json['complainChargeRemarks'];
    solveId = json['solveId'];
    assigneDate = json['assigneDate'];
    assigneRemarks = json['assigneRemarks'];
    itemName = json['itemName'];
    itemID = json['itemID'];
    packageId = json['packageId'];
    packageCharges = (json['packageCharges'] ?? 0).toDouble();
    assignName = json['assignName'];
    assignMobileNoName = json['assignMobileNoName'];
    solveName = json['solveName'];
    packageName = json['packageName'];
    endTime = json['endTime'];
    startTime = json['startTime'];
    duration = json['duration'];
    serialNo = json['serialNo'];
    workingStatus = json['workingStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['complainId'] = complainId;
    data['complainNo'] = complainNo;
    data['complainDate'] = complainDate;
    data['mobileNo'] = mobileNo;
    data['customerName'] = customerName;
    data['address'] = address;
    data['crby'] = crby;
    data['status'] = status;
    data['otherProblem'] = otherProblem;
    data['assignUserId'] = assignUserId;
    data['solveDate'] = solveDate;
    data['remarks'] = remarks;
    data['complainChargeRemarks'] = complainChargeRemarks;
    data['solveId'] = solveId;
    data['assigneDate'] = assigneDate;
    data['assigneRemarks'] = assigneRemarks;
    data['itemName'] = itemName;
    data['itemID'] = itemID;
    data['packageId'] = packageId;
    data['packageCharges'] = packageCharges;
    data['assignName'] = assignName;
    data['assignMobileNoName'] = assignMobileNoName;
    data['solveName'] = solveName;
    data['packageName'] = packageName;
    data['endTime'] = endTime;
    data['startTime'] = startTime;
    data['duration'] = duration;
    data['serialNo'] = serialNo;
    data['workingStatus'] = workingStatus;
    return data;
  }
}