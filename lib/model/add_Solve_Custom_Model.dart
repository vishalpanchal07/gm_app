import 'dart:io';

class SolveAddModel {
  String? complainId;
  String? userId;
  String? solveDate;
  String? remarks;
  String? total;
  String? serviceCharges;
  String? generalDiscount;
  String? roundOf;
  String? roundOfAmt;
  String? grandTotal;
  String? receivedAmt;
  String? remainingAmt;
  List<Map<String, dynamic>> complainAssignDetailsJson;
  File? SelectFile;
  File? SelectFile1;

  SolveAddModel(
      this.complainId,
    this.userId,
    this.solveDate,
    this.remarks,
    this.total,
    this.serviceCharges,
    this.generalDiscount,
    this.roundOf,
    this.roundOfAmt,
    this.grandTotal,
    this.receivedAmt,
    this.remainingAmt,
    this.complainAssignDetailsJson,
    this.SelectFile,
      this.SelectFile1
  );
}
