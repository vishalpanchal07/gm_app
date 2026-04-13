class GetServiceUserLocationModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<ServiceUserLocationData>? data;

  GetServiceUserLocationModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GetServiceUserLocationModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = List<ServiceUserLocationData>.from(
        json['data'].map((v) => ServiceUserLocationData.fromJson(v)),
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'succeeded': succeeded,
      'message': message,
      'status': status,
      'errors': errors,
      'data': data?.map((v) => v.toJson()).toList(),
    };
  }
}
class ServiceUserLocationData {
  int? solveId;
  String? lat;
  String? long;
  String? endLat;
  String? endLong;
  int? serviceId;
  String? solveDate;
  String? endTime;

  ServiceUserLocationData({
    this.solveId,
    this.lat,
    this.long,
    this.endLat,
    this.endLong,
    this.serviceId,
    this.solveDate,
    this.endTime,
  });

  ServiceUserLocationData.fromJson(Map<String, dynamic> json) {
    solveId = json['solveId'];
    lat = json['lat'];
    long = json['long'];
    endLat = json['endLat'];
    endLong = json['endLong'];
    serviceId = json['serviceId'];
    solveDate = json['solveDate'];
    endTime = json['endTime'];
  }

  Map<String, dynamic> toJson() {
    return {
      'solveId': solveId,
      'lat': lat,
      'long': long,
      'endLat': endLat,
      'endLong': endLong,
      'serviceId': serviceId,
      'solveDate': solveDate,
      'endTime': endTime,
    };
  }
}
