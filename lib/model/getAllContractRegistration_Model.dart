class GetAllContractRegistrationModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ContractRegistrationData>? data;

  GetAllContractRegistrationModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetAllContractRegistrationModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <ContractRegistrationData>[];
      json['data'].forEach((v) {
        data!.add(ContractRegistrationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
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
class ContractRegistrationData {
  int? contractId;
  int? contractNo;
  String? reContractNo;
  String? contractDate;
  int? comId;
  String? address;
  String? purchaseDate;
  String? cp1;
  String? cn;
  String? amcType;
  String? paymentTerms;
  int? priceTermsAndCondID;
  double? gst;
  double? totalAmount;
  String? remarks;
  double? cgstamt;
  double? sgstamt;
  double? igstamt;
  double? total;
  String? crby;
  int? financialYear;
  String? crDt;
  int? status;
  String? companyName;
  double? totalQty;
  String? contractEndDate;
  int? paystatus;


  ContractRegistrationData({
    this.contractId,
    this.contractNo,
    this.reContractNo,
    this.contractDate,
    this.comId,
    this.address,
    this.purchaseDate,
    this.cp1,
    this.cn,
    this.amcType,
    this.paymentTerms,
    this.priceTermsAndCondID,
    this.gst,
    this.totalAmount,
    this.remarks,
    this.cgstamt,
    this.sgstamt,
    this.igstamt,
    this.total,
    this.crby,
    this.financialYear,
    this.crDt,
    this.status,
    this.companyName,
    this.totalQty,
    this.contractEndDate,
    this.paystatus,
  });

  ContractRegistrationData.fromJson(Map<String, dynamic> json) {
    contractId = json['contractId'];
    contractNo = json['contractNo'];
    reContractNo = json['reContractNo'];
    contractDate = json['contractDate'];
    comId = json['comId'];
    address = json['address'];
    purchaseDate = json['purchaseDate'];
    cp1 = json['cp1'];
    cn = json['cn'];
    amcType = json['amcType'];
    paymentTerms = json['paymentTerms'];
    priceTermsAndCondID = json['priceTermsAndCondID'];
    gst = (json['gst'] as num?)?.toDouble();
    totalAmount = (json['totalAmount'] as num?)?.toDouble();
    remarks = json['remarks'];
    cgstamt = (json['cgstamt'] as num?)?.toDouble();
    sgstamt = (json['sgstamt'] as num?)?.toDouble();
    igstamt = (json['igstamt'] as num?)?.toDouble();
    total = (json['total'] as num?)?.toDouble();
    crby = json['crby'];
    financialYear = json['financialYear'];
    crDt = json['crDt'];
    status = json['status'];
    companyName = json['companyName'];
    totalQty = json['totalQty'];
    contractEndDate = json['contractEndDate'];
    paystatus = json['paystatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['contractId'] = contractId;
    data['contractNo'] = contractNo;
    data['reContractNo'] = reContractNo;
    data['contractDate'] = contractDate;
    data['comId'] = comId;
    data['address'] = address;
    data['purchaseDate'] = purchaseDate;
    data['cp1'] = cp1;
    data['cn'] = cn;
    data['amcType'] = amcType;
    data['paymentTerms'] = paymentTerms;
    data['priceTermsAndCondID'] = priceTermsAndCondID;
    data['gst'] = gst;
    data['totalAmount'] = totalAmount;
    data['remarks'] = remarks;
    data['cgstamt'] = cgstamt;
    data['sgstamt'] = sgstamt;
    data['igstamt'] = igstamt;
    data['total'] = total;
    data['crby'] = crby;
    data['financialYear'] = financialYear;
    data['crDt'] = crDt;
    data['status'] = status;
    data['companyName'] = companyName;
    data['totalQty'] = totalQty;
    data['contractEndDate'] = contractEndDate;
    data['paystatus'] = paystatus;
    return data;
  }
}
