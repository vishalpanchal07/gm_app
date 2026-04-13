// class GetSolveByIDModel {
//   int? pageNumber;
//   int? pageSize;
//   bool? succeeded;
//   String? message;
//   int? status;
//   dynamic errors;
//   List<SolveData>? data;
//
//   GetSolveByIDModel({
//     this.pageNumber,
//     this.pageSize,
//     this.succeeded,
//     this.message,
//     this.status,
//     this.errors,
//     this.data,
//   });
//
//   GetSolveByIDModel.fromJson(Map<String, dynamic> json) {
//     pageNumber = json['pageNumber'];
//     pageSize = json['pageSize'];
//     succeeded = json['succeeded'];
//     message = json['message'];
//     status = json['status'];
//     errors = json['errors'];
//
//     if (json['data'] != null) {
//       data = <SolveData>[];
//       json['data'].forEach((v) {
//         data!.add(SolveData.fromJson(v));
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
//
//     if (data != null) {
//       map['data'] = data!.map((e) => e.toJson()).toList();
//     }
//     return map;
//   }
// }
// class SolveData {
//   int? complainId;
//   int? solveId;
//   String? solveName;
//   String? solveDate;
//   double? total;
//   double? serviceCharges;
//   double? generalDiscount;
//   String? roundOf;
//   double? roundOfAmt;
//   double? grandTotal;
//   double? receivedAmt;
//   double? remainingAmt;
//   String? remarks;
//   List<SolveChilds>? solveChilds;
//
//   SolveData({
//     this.complainId,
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
//     this.solveChilds,
//   });
//
//   SolveData.fromJson(Map<String, dynamic> json) {
//     complainId = json['complainId'];
//     solveId = json['solveId'];
//     solveName = json['solveName'];
//     solveDate = json['solveDate'];
//     total = (json['total'] ?? 0).toDouble();
//     serviceCharges = (json['serviceCharges'] ?? 0).toDouble();
//     generalDiscount = (json['generalDiscount'] ?? 0).toDouble();
//     roundOf = json['roundOf'];
//     roundOfAmt = (json['roundOfAmt'] ?? 0).toDouble();
//     grandTotal = (json['grandTotal'] ?? 0).toDouble();
//     receivedAmt = (json['receivedAmt'] ?? 0).toDouble();
//     remainingAmt = (json['remainingAmt'] ?? 0).toDouble();
//     remarks = json['remarks'];
//
//     if (json['solveChilds'] != null) {
//       solveChilds = <SolveChilds>[];
//       json['solveChilds'].forEach((v) {
//         solveChilds!.add(SolveChilds.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> map = {};
//     map['complainId'] = complainId;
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
//
//     if (solveChilds != null) {
//       map['solveChilds'] = solveChilds!.map((e) => e.toJson()).toList();
//     }
//     return map;
//   }
// }
// class SolveChilds {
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
//   SolveChilds({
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
//   SolveChilds.fromJson(Map<String, dynamic> json) {
//     srNo = json['srNo'];
//     itemID = json['itemID'];
//     itemName = json['itemName'];
//     brandID = json['brandID'];
//     brandName = json['brandName'];
//     quantity = (json['quantity'] ?? 0).toDouble();
//     rate = (json['rate'] ?? 0).toDouble();
//     amount = (json['amount'] ?? 0).toDouble();
//     discPer = (json['discPer'] ?? 0).toDouble();
//     discAmt = (json['discAmt'] ?? 0).toDouble();
//     subAmt = (json['subAmt'] ?? 0).toDouble();
//     sTaxAmt = (json['sTaxAmt'] ?? 0).toDouble();
//     cTaxAmt = (json['cTaxAmt'] ?? 0).toDouble();
//     iTaxAmt = (json['iTaxAmt'] ?? 0).toDouble();
//     netAmt = (json['netAmt'] ?? 0).toDouble();
//   }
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
class GetSolveByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<SolveData>? data;

  GetSolveByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetSolveByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <SolveData>[];
      json['data'].forEach((v) {
        data!.add(SolveData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['pageNumber'] = pageNumber;
    json['pageSize'] = pageSize;
    json['succeeded'] = succeeded;
    json['message'] = message;
    json['status'] = status;
    json['errors'] = errors;

    if (data != null) {
      json['data'] = data!.map((v) => v.toJson()).toList();
    }
    return json;
  }
}
class SolveData {
  int? complainId;
  int? solveId;
  String? solveName;
  String? solveDate;
  double? total;
  double? serviceCharges;
  double? generalDiscount;
  String? roundOf;
  double? roundOfAmt;
  double? grandTotal;
  double? receivedAmt;
  double? remainingAmt;
  String? remarks;
  String? masterImage;
  String? masterSignature;
  List<SolveChild>? solveChilds;

  SolveData({
    this.complainId,
    this.solveId,
    this.solveName,
    this.solveDate,
    this.total,
    this.serviceCharges,
    this.generalDiscount,
    this.roundOf,
    this.roundOfAmt,
    this.grandTotal,
    this.receivedAmt,
    this.remainingAmt,
    this.remarks,
    this.masterImage,
    this.masterSignature,
    this.solveChilds,
  });

  SolveData.fromJson(Map<String, dynamic> json) {
    complainId = json['complainId'];
    solveId = json['solveId'];
    solveName = json['solveName'];
    solveDate = json['solveDate'];
    total = (json['total'] as num?)?.toDouble();
    serviceCharges = (json['serviceCharges'] as num?)?.toDouble();
    generalDiscount = (json['generalDiscount'] as num?)?.toDouble();
    roundOf = json['roundOf'];
    roundOfAmt = (json['roundOfAmt'] as num?)?.toDouble();
    grandTotal = (json['grandTotal'] as num?)?.toDouble();
    receivedAmt = (json['receivedAmt'] as num?)?.toDouble();
    remainingAmt = (json['remainingAmt'] as num?)?.toDouble();
    remarks = json['remarks'];
    masterImage = json['masterImage'];
    masterSignature = json['masterSignature'];

    if (json['solveChilds'] != null) {
      solveChilds = <SolveChild>[];
      json['solveChilds'].forEach((v) {
        solveChilds!.add(SolveChild.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['complainId'] = complainId;
    json['solveId'] = solveId;
    json['solveName'] = solveName;
    json['solveDate'] = solveDate;
    json['total'] = total;
    json['serviceCharges'] = serviceCharges;
    json['generalDiscount'] = generalDiscount;
    json['roundOf'] = roundOf;
    json['roundOfAmt'] = roundOfAmt;
    json['grandTotal'] = grandTotal;
    json['receivedAmt'] = receivedAmt;
    json['remainingAmt'] = remainingAmt;
    json['remarks'] = remarks;
    json['masterImage'] = masterImage;
    json['masterSignature'] = masterSignature;

    if (solveChilds != null) {
      json['solveChilds'] =
          solveChilds!.map((v) => v.toJson()).toList();
    }
    return json;
  }
}
class SolveChild {
  int? srNo;
  int? itemID;
  String? itemName;
  int? brandID;
  String? brandName;
  double? quantity;
  double? rate;
  double? amount;
  double? discPer;
  double? discAmt;
  double? subAmt;
  double? sTaxAmt;
  double? cTaxAmt;
  double? iTaxAmt;
  double? netAmt;

  SolveChild({
    this.srNo,
    this.itemID,
    this.itemName,
    this.brandID,
    this.brandName,
    this.quantity,
    this.rate,
    this.amount,
    this.discPer,
    this.discAmt,
    this.subAmt,
    this.sTaxAmt,
    this.cTaxAmt,
    this.iTaxAmt,
    this.netAmt,
  });

  SolveChild.fromJson(Map<String, dynamic> json) {
    srNo = json['srNo'];
    itemID = json['itemID'];
    itemName = json['itemName'];
    brandID = json['brandID'];
    brandName = json['brandName'];
    quantity = (json['quantity'] as num?)?.toDouble();
    rate = (json['rate'] as num?)?.toDouble();
    amount = (json['amount'] as num?)?.toDouble();
    discPer = (json['discPer'] as num?)?.toDouble();
    discAmt = (json['discAmt'] as num?)?.toDouble();
    subAmt = (json['subAmt'] as num?)?.toDouble();
    sTaxAmt = (json['sTaxAmt'] as num?)?.toDouble();
    cTaxAmt = (json['cTaxAmt'] as num?)?.toDouble();
    iTaxAmt = (json['iTaxAmt'] as num?)?.toDouble();
    netAmt = (json['netAmt'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'itemID': itemID,
      'itemName': itemName,
      'brandID': brandID,
      'brandName': brandName,
      'quantity': quantity,
      'rate': rate,
      'amount': amount,
      'discPer': discPer,
      'discAmt': discAmt,
      'subAmt': subAmt,
      'sTaxAmt': sTaxAmt,
      'cTaxAmt': cTaxAmt,
      'iTaxAmt': iTaxAmt,
      'netAmt': netAmt,
    };
  }
}
