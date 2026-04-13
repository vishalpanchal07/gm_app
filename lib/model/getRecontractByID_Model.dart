class GetReContractByIDModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ReContractByIdData>? data;

  GetReContractByIDModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetReContractByIDModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    if (json['data'] != null) {
      data = <ReContractByIdData>[];
      json['data'].forEach((v) {
        data!.add(ReContractByIdData.fromJson(v));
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
class ReContractByIdData {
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
  String? ptcTitalNm;

  List<ReContractChildData>? getContractChilds;
  List<ReContractPriceTermsData>? getCPriceTermsAndCond;
  List<ReContractSerialNoData>? getContractSerialNo;

  ReContractByIdData({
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
    this.ptcTitalNm,
    this.getContractChilds,
    this.getCPriceTermsAndCond,
    this.getContractSerialNo,
  });

  ReContractByIdData.fromJson(Map<String, dynamic> json) {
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
    ptcTitalNm = json['ptcTitalNm'];

    if (json['getContractChilds'] != null) {
      getContractChilds = <ReContractChildData>[];
      json['getContractChilds'].forEach((v) {
        getContractChilds!.add(ReContractChildData.fromJson(v));
      });
    }

    if (json['getCPriceTermsAndCond'] != null) {
      getCPriceTermsAndCond = <ReContractPriceTermsData>[];
      json['getCPriceTermsAndCond'].forEach((v) {
        getCPriceTermsAndCond!.add(ReContractPriceTermsData.fromJson(v));
      });
    }

    if (json['getContractSerialNo'] != null) {
      getContractSerialNo = <ReContractSerialNoData>[];
      json['getContractSerialNo'].forEach((v) {
        getContractSerialNo!.add(ReContractSerialNoData.fromJson(v));
      });
    }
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
    data['ptcTitalNm'] = ptcTitalNm;

    if (getContractChilds != null) {
      data['getContractChilds'] =
          getContractChilds!.map((v) => v.toJson()).toList();
    }
    if (getCPriceTermsAndCond != null) {
      data['getCPriceTermsAndCond'] =
          getCPriceTermsAndCond!.map((v) => v.toJson()).toList();
    }

    if (getContractSerialNo != null) {
      data['getContractSerialNo'] =
          getContractSerialNo!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class ReContractChildData {
  int? contractId;
  int? contractChildId;
  int? srNo;
  int? itemID;
  String? itemName;
  String? description;
  String? block;
  String? contractStartDate;
  String? contractEndDate;
  String? licenceEndDate;
  double? qty;
  double? rate;
  double? amount;
  int? taxID;
  double? iTaxamt;
  double? sTaxamt;
  double? cTaxamt;
  double? netamt;
  String? itemNameItemMsts;
  int? period;

  ReContractChildData.fromJson(Map<String, dynamic> json) {
    contractId = json['contractId'];
    contractChildId = json['contractChildId'];
    srNo = json['srNo'];
    itemID = json['itemID'];
    itemName = json['itemName'];
    description = json['description'];
    block = json['block'];
    contractStartDate = json['contractStartDate'];
    contractEndDate = json['contractEndDate'];
    licenceEndDate = json['licenceEndDate'];
    qty = (json['qty'] as num?)?.toDouble();
    rate = (json['rate'] as num?)?.toDouble();
    amount = (json['amount'] as num?)?.toDouble();
    taxID = json['taxID'];
    iTaxamt = (json['iTaxamt'] as num?)?.toDouble();
    sTaxamt = (json['sTaxamt'] as num?)?.toDouble();
    cTaxamt = (json['cTaxamt'] as num?)?.toDouble();
    netamt = (json['netamt'] as num?)?.toDouble();
    itemNameItemMsts = json['itemNameItemMsts'];
    period = json['period'];
  }

  Map<String, dynamic> toJson() {
    return {
      'contractId': contractId,
      'contractChildId': contractChildId,
      'srNo': srNo,
      'itemID': itemID,
      'itemName': itemName,
      'description': description,
      'block': block,
      'contractStartDate': contractStartDate,
      'contractEndDate': contractEndDate,
      'licenceEndDate': licenceEndDate,
      'qty': qty,
      'rate': rate,
      'amount': amount,
      'taxID': taxID,
      'iTaxamt': iTaxamt,
      'sTaxamt': sTaxamt,
      'cTaxamt': cTaxamt,
      'netamt': netamt,
      'itemNameItemMsts': itemNameItemMsts,
      'period': period,
    };
  }
}
class ReContractPriceTermsData {
  int? cPriceTermsAndCondID;
  int? cSrNo;
  int? cGroupNo;
  String? cParameterName;
  String? cParameterValue;

  ReContractPriceTermsData.fromJson(Map<String, dynamic> json) {
    cPriceTermsAndCondID = json['cPriceTermsAndCondID'];
    cSrNo = json['cSrNo'];
    cGroupNo = json['cGroupNo'];
    cParameterName = json['cParameterName'];
    cParameterValue = json['cParameterValue'];
  }

  Map<String, dynamic> toJson() {
    return {
      'cPriceTermsAndCondID': cPriceTermsAndCondID,
      'cSrNo': cSrNo,
      'cGroupNo': cGroupNo,
      'cParameterName': cParameterName,
      'cParameterValue': cParameterValue,
    };
  }
}
class ReContractSerialNoData {
  int? contractPrefixChildId;
  int? srNo;
  int? contractId;
  int? contractChildId;
  String? machineSrNo;
  String? startDate;
  String? endDate;

  ReContractSerialNoData({
    this.contractPrefixChildId,
    this.srNo,
    this.contractId,
    this.contractChildId,
    this.machineSrNo,
    this.startDate,
    this.endDate,
  });

  ReContractSerialNoData.fromJson(Map<String, dynamic> json) {
    contractPrefixChildId = json['contractPrefixChildId'];
    srNo = json['srNo'];
    contractId = json['contractId'];
    contractChildId = json['contractChildId'];
    machineSrNo = json['machineSrNo'];
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    return {
      'contractPrefixChildId': contractPrefixChildId,
      'srNo': srNo,
      'contractId': contractId,
      'contractChildId': contractChildId,
      'machineSrNo': machineSrNo,
      'startDate': startDate,
      'endDate': endDate,
    };
  }
}