// class GetServiceSolveByIDModel {
//   int? pageNumber;
//   int? pageSize;
//   bool? succeeded;
//   String? message;
//   int? status;
//   dynamic errors;
//   List<ServiceSolveData>? data;
//
//   GetServiceSolveByIDModel({
//     this.pageNumber,
//     this.pageSize,
//     this.succeeded,
//     this.message,
//     this.status,
//     this.errors,
//     this.data,
//   });
//
//   GetServiceSolveByIDModel.fromJson(Map<String, dynamic> json) {
//     pageNumber = json['pageNumber'];
//     pageSize = json['pageSize'];
//     succeeded = json['succeeded'];
//     message = json['message'];
//     status = json['status'];
//     errors = json['errors'];
//
//     if (json['data'] != null) {
//       data = <ServiceSolveData>[];
//       json['data'].forEach((v) {
//         data!.add(ServiceSolveData.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['pageNumber'] = pageNumber;
//     map['pageSize'] = pageSize;
//     map['succeeded'] = succeeded;
//     map['message'] = message;
//     map['status'] = status;
//     map['errors'] = errors;
//     if (data != null) {
//       map['data'] = data!.map((v) => v.toJson()).toList();
//     }
//     return map;
//   }
// }
// class ServiceSolveData {
//   int? serviceId;
//   int? solveId;
//   String? solveName;
//   String? solveDate;
//   double? total;
//   double? serviceCharges;
//   double? generalDiscount;
//   double? roundOf;
//   double? roundOfAmt;
//   double? grandTotal;
//   double? receivedAmt;
//   double? remainingAmt;
//   String? remarks;
//   String? masterImage;
//   String? masterSignature;
//   String? userName;
//   String? person;
//   List<ServiceSolveChild>? solveChilds;
//
//   ServiceSolveData({
//     this.serviceId,
//     this.solveId,
//     this.solveName,
//     this.solveDate,
//     this.total,
//     this.serviceCharges,
//     this.generalDiscount,
//     this.roundOf,
//     this.roundOfAmt,
//     this.grandTotal,
//     this.receivedAmt,
//     this.remainingAmt,
//     this.remarks,
//     this.masterImage,
//     this.masterSignature,
//     this.userName,
//     this.person,
//     this.solveChilds,
//   });
//
//   ServiceSolveData.fromJson(Map<String, dynamic> json) {
//     serviceId = json['serviceId'];
//     solveId = json['solveId'];
//     solveName = json['solveName'];
//     solveDate = json['solveDate'];
//
//     total = _toDouble(json['total']);
//     serviceCharges = _toDouble(json['serviceCharges']);
//     generalDiscount = _toDouble(json['generalDiscount']);
//     roundOf = _toDouble(json['roundOf']);
//     roundOfAmt = _toDouble(json['roundOfAmt']);
//     grandTotal = _toDouble(json['grandTotal']);
//     receivedAmt = _toDouble(json['receivedAmt']);
//     remainingAmt = _toDouble(json['remainingAmt']);
//
//     remarks = json['remarks'];
//     masterImage = json['masterImage'];
//     masterSignature = json['masterSignature'];
//     userName = json['userName'];
//     person = json['person'];
//
//     if (json['solveChilds'] != null) {
//       solveChilds = List<ServiceSolveChild>.from(
//         json['solveChilds'].map((v) => ServiceSolveChild.fromJson(v)),
//       );
//     }
//   }
//
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['serviceId'] = serviceId;
//     map['solveId'] = solveId;
//     map['solveName'] = solveName;
//     map['solveDate'] = solveDate;
//     map['total'] = total;
//     map['serviceCharges'] = serviceCharges;
//     map['generalDiscount'] = generalDiscount;
//     map['roundOf'] = roundOf;
//     map['roundOfAmt'] = roundOfAmt;
//     map['grandTotal'] = grandTotal;
//     map['receivedAmt'] = receivedAmt;
//     map['remainingAmt'] = remainingAmt;
//     map['remarks'] = remarks;
//     map['masterImage'] = masterImage;
//     map['masterSignature'] = masterSignature;
//     map['userName'] = userName;
//     map['person'] = person;
//     if (solveChilds != null) {
//       map['solveChilds'] = solveChilds!.map((v) => v.toJson()).toList();
//     }
//     return map;
//   }
// }
// class ServiceSolveChild {
//   int? srNo;
//   int? itemID;
//   String? itemName;
//   int? brandID;
//   String? brandName;
//   double? quantity;
//   double? rate;
//   double? amount;
//   double? discPer;
//   double? discAmt;
//   double? subAmt;
//   double? sTaxAmt;
//   double? cTaxAmt;
//   double? iTaxAmt;
//   double? netAmt;
//
//   ServiceSolveChild({
//     this.srNo,
//     this.itemID,
//     this.itemName,
//     this.brandID,
//     this.brandName,
//     this.quantity,
//     this.rate,
//     this.amount,
//     this.discPer,
//     this.discAmt,
//     this.subAmt,
//     this.sTaxAmt,
//     this.cTaxAmt,
//     this.iTaxAmt,
//     this.netAmt,
//   });
//
//   ServiceSolveChild.fromJson(Map<String, dynamic> json) {
//     srNo = json['srNo'];
//     itemID = json['itemID'];
//     itemName = json['itemName'];
//     brandID = json['brandID'];
//     brandName = json['brandName'];
//
//     quantity = _toDouble(json['quantity']);
//     rate = _toDouble(json['rate']);
//     amount = _toDouble(json['amount']);
//     discPer = _toDouble(json['discPer']);
//     discAmt = _toDouble(json['discAmt']);
//     subAmt = _toDouble(json['subAmt']);
//     sTaxAmt = _toDouble(json['sTaxAmt']);
//     cTaxAmt = _toDouble(json['cTaxAmt']);
//     iTaxAmt = _toDouble(json['iTaxAmt']);
//     netAmt = _toDouble(json['netAmt']);
//   }
//
//
//   Map<String, dynamic> toJson() {
//     return {
//       'srNo': srNo,
//       'itemID': itemID,
//       'itemName': itemName,
//       'brandID': brandID,
//       'brandName': brandName,
//       'quantity': quantity,
//       'rate': rate,
//       'amount': amount,
//       'discPer': discPer,
//       'discAmt': discAmt,
//       'subAmt': subAmt,
//       'sTaxAmt': sTaxAmt,
//       'cTaxAmt': cTaxAmt,
//       'iTaxAmt': iTaxAmt,
//       'netAmt': netAmt,
//     };
//   }
// }
// double? _toDouble(dynamic value) {
//   if (value == null) return null;
//   if (value is num) return value.toDouble();
//   if (value is String) return double.tryParse(value);
//   return null;
// }
class GetServiceSolveByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ServiceSolveData>? data;

  GetServiceSolveByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  factory GetServiceSolveByIDModel.fromJson(Map<String, dynamic> json) {
    return GetServiceSolveByIDModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      succeeded: json['succeeded'],
      message: json['message'],
      status: json['status'],
      errors: json['errors'],
      data: json['data'] == null
          ? []
          : List<ServiceSolveData>.from(
        json['data'].map((x) => ServiceSolveData.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'succeeded': succeeded,
      'message': message,
      'status': status,
      'errors': errors,
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}
class ServiceSolveData {
  int? serviceId;
  int? solveId;
  String? solveName;
  String? solveDate;
  double? total;
  double? receivedAmt;
  double? remainingAmt;
  String? remarks;
  String? masterImage;
  String? masterSignature;
  String? userName;
  String? person;
  String? totalLifts;
  String? doneLift;
  String? remainingLift;
  List<ServiceSolveChild>? solveChilds;

  ServiceSolveData({
    this.serviceId,
    this.solveId,
    this.solveName,
    this.solveDate,
    this.total,
    this.receivedAmt,
    this.remainingAmt,
    this.remarks,
    this.masterImage,
    this.masterSignature,
    this.userName,
    this.person,
    this.totalLifts,
    this.doneLift,
    this.remainingLift,
    this.solveChilds,
  });

  factory ServiceSolveData.fromJson(Map<String, dynamic> json) {
    return ServiceSolveData(
      serviceId: json['serviceId'],
      solveId: json['solveId'],
      solveName: json['solveName'],
      solveDate: json['solveDate'],
      total: (json['total'] ?? 0).toDouble(),
      receivedAmt: (json['receivedAmt'] ?? 0).toDouble(),
      remainingAmt: (json['remainingAmt'] ?? 0).toDouble(),
      remarks: json['remarks'],
      masterImage: json['masterImage'],
      masterSignature: json['masterSignature'],
      userName: json['userName'],
      person: json['person'],
      totalLifts: json['totalLifts'],
      doneLift: json['doneLift'],
      remainingLift: json['remainingLift'],
      solveChilds: json['solveChilds'] == null
          ? []
          : List<ServiceSolveChild>.from(
        json['solveChilds'].map((x) => ServiceSolveChild.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId,
      'solveId': solveId,
      'solveName': solveName,
      'solveDate': solveDate,
      'total': total,
      'receivedAmt': receivedAmt,
      'remainingAmt': remainingAmt,
      'remarks': remarks,
      'masterImage': masterImage,
      'masterSignature': masterSignature,
      'userName': userName,
      'person': person,
      'totalLifts': totalLifts,
      'doneLift': doneLift,
      'remainingLift': remainingLift,
      'solveChilds': solveChilds?.map((x) => x.toJson()).toList(),
    };
  }
}
class ServiceSolveChild {
  int? srNo;
  String? serviceBlock;
  String? serviceDescription;
  double? amount;

  ServiceSolveChild({
    this.srNo,
    this.serviceBlock,
    this.serviceDescription,
    this.amount,
  });

  factory ServiceSolveChild.fromJson(Map<String, dynamic> json) {
    return ServiceSolveChild(
      srNo: json['srNo'],
      serviceBlock: json['serviceBlock'],
      serviceDescription: json['serviceDescription'],
      amount: (json['amount'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'serviceBlock': serviceBlock,
      'serviceDescription': serviceDescription,
      'amount': amount,
    };
  }
}
