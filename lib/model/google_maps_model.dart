
class GoogleMapsModel {
  int? pageNumber;
  int? pageSize;
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  List<GoogleMapsData>? data;

  GoogleMapsModel({
    this.pageNumber,
    this.pageSize,
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  GoogleMapsModel.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];

    if (json['data'] != null) {
      data = <GoogleMapsData>[];
      json['data'].forEach((v) {
        data!.add(GoogleMapsData.fromJson(v));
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
class GoogleMapsData {
  int? solveId;
  String? lat;
  String? long;
  String? endLat;
  String? endLong;
  String? endTime;
  int? complainId;
  String? solveDate;

  GoogleMapsData({
    this.solveId,
    this.lat,
    this.long,
    this.endLat,
    this.endLong,
    this.endTime,
    this.complainId,
    this.solveDate,
  });

  GoogleMapsData.fromJson(Map<String, dynamic> json) {
    solveId = json['solveId'];
    lat = json['lat'];
    long = json['long'];
    endLat = json['endLat'];
    endLong = json['endLong'];
    endTime = json['endTime'];
    complainId = json['complainId'];
    solveDate = json['solveDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['solveId'] = solveId;
    data['lat'] = lat;
    data['long'] = long;
    data['endLat'] = endLat;
    data['endLong'] = endLong;
    data['endTime'] = endTime;
    data['complainId'] = complainId;
    data['solveDate'] = solveDate;
    return data;
  }
}
