import 'dart:io';

class ServiceSolveAddModel {
  String? serviceId;
  String? userId;
  String? solveDate;
  String? remarks;
  String? total;
  String? doneLift;
  String? remainingLift;
  // String? serviceCharges;
  // String? generalDiscount;
  // String? roundOf;
  // String? roundOfAmt;
  // String? grandTotal;
  String? receivedAmt;
  String? remainingAmt;
  List<Map<String, dynamic>> serviceAssignDetailsJson;
  File? SelectFile;
  File? SelectFile1;

  ServiceSolveAddModel(
      this.serviceId,
      this.userId,
      this.solveDate,
      this.remarks,
      this.total,
      this.doneLift,
      this.remainingLift,
      // this.serviceCharges,
      // this.generalDiscount,
      // this.roundOf,
      // this.roundOfAmt,
      // this.grandTotal,
      this.receivedAmt,
      this.remainingAmt,
      this.serviceAssignDetailsJson,
      this.SelectFile,
      this.SelectFile1
      );
}
