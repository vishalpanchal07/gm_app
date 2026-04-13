class CurrentMonthDashboardModel {
  bool? succeeded;
  String? message;
  int? status;
  dynamic errors;
  Data? data;

  CurrentMonthDashboardModel({
    this.succeeded,
    this.message,
    this.status,
    this.errors,
    this.data,
  });

  CurrentMonthDashboardModel.fromJson(Map<String, dynamic> json) {
    succeeded = json['succeeded'];
    message = json['message'];
    status = json['status'];
    errors = json['errors'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['succeeded'] = succeeded;
    data['message'] = message;
    data['status'] = status;
    data['errors'] = errors;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}
class Data {
  List<Complain>? complain;
  List<Attendance>? attendance;

  Data({this.complain, this.attendance});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['complain'] != null) {
      complain = [];
      json['complain'].forEach((v) {
        complain!.add(Complain.fromJson(v));
      });
    }

    if (json['attendance'] != null) {
      attendance = [];
      json['attendance'].forEach((v) {
        attendance!.add(Attendance.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (complain != null) {
      data['complain'] = complain!.map((v) => v.toJson()).toList();
    }
    if (attendance != null) {
      data['attendance'] = attendance!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class Complain {
  int? totalComplain;
  int? overdueComplainSolve;
  int? todaySolveComplain;

  Complain({
    this.totalComplain,
    this.overdueComplainSolve,
    this.todaySolveComplain,
  });

  Complain.fromJson(Map<String, dynamic> json) {
    totalComplain = json['totalComplain'];
    overdueComplainSolve = json['overdueComplainSolve'];
    todaySolveComplain = json['todaySolveComplain'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['totalComplain'] = totalComplain;
    data['overdueComplainSolve'] = overdueComplainSolve;
    data['todaySolveComplain'] = todaySolveComplain;
    return data;
  }
}
class Attendance {
  String? startTime;
  String? endTime;
  String? breakInTime;
  String? breakOutTime;

  Attendance({
    this.startTime,
    this.endTime,
    this.breakInTime,
    this.breakOutTime,
  });

  Attendance.fromJson(Map<String, dynamic> json) {
    startTime = json['startTime'];
    endTime = json['endTime'];
    breakInTime = json['breakInTime'];
    breakOutTime = json['breakOutTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['startTime'] = startTime;
    data['endTime'] = endTime;
    data['breakInTime'] = breakInTime;
    data['breakOutTime'] = breakOutTime;
    return data;
  }
}