import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/model/GetSalesDataBySerialNo_Model.dart';
import 'package:gmapp/model/getAllProblem_Model.dart';
import 'package:gmapp/model/getServiceDataBySerialNo_Model.dart';
import 'package:intl/intl.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../common/constant.dart';
import '../model/DistributorByUser_Model.dart';
import '../model/GetAllServiceRegistration_Model.dart';
import '../model/GetAllServiceType_Model.dart';
import '../model/GetServiceAssignByID_Model.dart';
import '../model/GetServiceByID_Model.dart';
import '../model/GetServiceNo_Model.dart';
import '../model/GetServiceSolveByID_Model.dart';
import '../model/GetServiceUserLocation_Model.dart';
import '../model/GgtLeadFollowUpById_Model.dart';
import '../model/OrderbyDistributor_Model.dart';
import '../model/ServiceSignatureUpload_Model.dart';
import '../model/ServiceSolve_Model.dart';
import '../model/ServiceWorkingStatus_Model.dart';
import '../model/ServiceimgUpload_Model.dart';
import '../model/add_Assign_Model.dart';
import '../model/add_Complain_Model.dart';
import '../model/add_Contract_Model.dart';
import '../model/add_LeadFollowUp_Model.dart';
import '../model/add_Lead_Model.dart';
import '../model/add_Recontract_Model.dart';
import '../model/add_ServiceAssign_Model.dart';
import '../model/add_Solve_model.dart';
import '../model/add_complain_image_model.dart';
import '../model/add_complain_sign_model.dart';
import '../model/add_customer_model.dart';
import '../model/add_expense_image_model.dart';
import '../model/add_expense_model.dart';
import '../model/add_follow_up_model.dart';
import '../model/add_order_image_model.dart';
import '../model/add_order_model.dart';
import '../model/add_payment_Image_model.dart';
import '../model/add_payment_model.dart';
import '../model/add_serialnos_model.dart';
import '../model/add_service_model.dart';
import '../model/add_visit_image_model.dart';
import '../model/add_visit_model.dart';
import '../model/attendance_model.dart';
import '../model/brand_Model.dart';
import '../model/brand_master_list_model.dart';
import '../model/break_in_attedance_model.dart';
import '../model/cancle_order_model.dart';
import '../model/change_password_model.dart';
import '../model/city_list_model.dart';
import '../model/complain_no_model.dart';
import '../model/current_location_model.dart';
import '../model/current_month_dashboard_model.dart';
import '../model/customerDropdown_Model.dart';
import '../model/customerLocation_Model.dart';
import '../model/customer_list_model.dart';
import '../model/deleteComplain_Model.dart';
import '../model/deleteContract_Model.dart';
import '../model/deleteLead_Model.dart';
import '../model/deleteService_Model.dart';
import '../model/delete_LeadFollowUp_Model.dart';
import '../model/delete_expense_model.dart';
import '../model/distibutor_list_model.dart';
import '../model/edit_Lead_Followup_Model.dart';
import '../model/edit_follow_up_model.dart';
import '../model/follow_up_list_model.dart';
import '../model/geetAssignByID_Model.dart';
import '../model/getAllCompany_Model.dart';
import '../model/getAllComplainRegistration_Model.dart';
import '../model/getAllComplainType_Model.dart';
import '../model/getAllContractRegistration_Model.dart';
import '../model/getAllLead_Model.dart';
import '../model/getAllPackage_Model.dart';
import '../model/getAllTermsAndCond_Model.dart';
import '../model/getAllUser_Model.dart';
import '../model/getComplainByID_Model.dart';
import '../model/getComplainDataByContactNo_Model.dart';
import '../model/getComplainData_Model.dart';
import '../model/getContractByID_Model.dart';
import '../model/getLeadByID_Model.dart';
import '../model/getRecontractByID_Model.dart';
import '../model/getSolveByID_Model.dart';
import '../model/getTermsAndCondByID_Model.dart';
import '../model/get_Bit_List_Model.dart';
import '../model/get_CompanyBy_BitList_Model.dart';
import '../model/get_SerialNos_Model.dart';
import '../model/get_expense_list_model.dart';
import '../model/get_expense_type_list_model.dart';
import '../model/get_order_list_model.dart';
import '../model/get_payment_model.dart';
import '../model/get_profile_model.dart';
import '../model/get_sales_model.dart';
import '../model/get_visit_list_model.dart';
import '../model/google_maps_model.dart';
import '../model/item_Model.dart';
import '../model/item_master_list_model.dart';
import '../model/leadFollowUp_Model.dart';
import '../model/login_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../model/manager-along_person_model.dart';
import '../model/manager_employee_list_model.dart';
import '../model/previous_month_dashboard_model.dart';
import '../model/search_expense_model.dart';
import '../model/search_order_model.dart';
import '../model/search_payment_model.dart';
import '../model/search_sales_model.dart';
import '../model/search_visit_model.dart';
import '../model/state_list_model.dart';
import '../model/update_visit_model.dart';
import '../model/user_profile_image_model.dart';
import '../model/user_profile_model.dart';
import '../model/view_customer_list_model.dart';
import '../model/view_expense_model.dart';
import '../model/view_order_model.dart';
import '../model/view_payment_model.dart';
import '../model/visit_type_model.dart';
import '../model/workingStatus_Model.dart';

class APICall {
  TextEditingController DateController = TextEditingController();

  Future<AddUserProfileImageModel> userProfileImage(File? data) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
        Uri.parse(
          "${Constant.PROFILE_IMAGE_UPLOAD}/${GetStorage().read('UserID')}",
        ),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddUserProfileImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddUserProfileImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<UserProfileModel> updateProfileResponse(
    String Name,
    String MobileNo,
    String UserEmail,
    String lastName,
    // String Address,
    // String Pincode,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.EDIT_PROFILE),
            body: json.encode({
              'userID': GetStorage().read('UserID'),
              'name': Name,
              'lastName': lastName,
              'MobileNo': MobileNo,
              'userEmail': UserEmail,
              // 'BirthDate': BirthDate,
              // 'Address': Address,
              // 'Pincode': Pincode,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
        print(
          "userProfiledResponse ---->: ${json.encode({'userID': GetStorage().read('UserID'), 'name': Name, 'lastName': lastName, 'MobileNo': MobileNo, 'userEmail': UserEmail})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UserProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UserProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Profile not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Profile not changed : $e');
    }
  }

  Future<GetProfileModel> getProfileResponse() async {
    try {
      var queryParams = {"UserID": GetStorage().read('UserID')};
      var response = await http
          .get(
            Uri.parse(
              Constant.GET_PROFILE,
            ).replace(queryParameters: queryParams),
            // body: json.encode({
            //   'UserID': GetStorage().read('UserID'),
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("userProfiledResponse: ${response.body}");
        print("userProfiledResponse: ${response}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetProfileModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetProfileModel.fromJson(body);
          return user;
        } else {
          throw Exception('Get Profile Data wrong');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Get Profile Data : $e');
    }
  }

  Future<AttendanceModel> attendanceResponse() async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.Attendance),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "Lat": GetStorage().read('lat'),
              "Long": GetStorage().read('long'),
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("AttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AttendanceModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AttendanceModel.fromJson(body);
          return user;
        } else {
          throw Exception('Attendance Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Attendance Data : $e');
    }
  }

  Future<BreakInAttendanceModel> breakAttendanceResponse() async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.BreakAttendance),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "Lat": GetStorage().read('lat'),
              "Long": GetStorage().read('long'),
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("breakAttendanceResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = BreakInAttendanceModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = BreakInAttendanceModel.fromJson(body);
          return user;
        } else {
          throw Exception('breakAttendanceResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to breakAttendanceResponse Data : $e');
    }
  }

  Future<LoginModel> loginResponse(String UserName, String Password) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.LOGIN),
            body: json.encode({
              "UserName": UserName, "Password": Password,
              // "DeviceType": Platform.isIOS ? '1' : '0',
              // "DeviceToken": GetStorage().read('fcm_token')
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("loginResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = LoginModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = LoginModel.fromJson(body);
          return user;
        } else {
          throw Exception('User Not Login');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to login: $e');
    }
  }

  // Future<CurrentMonthDashboardModel> currentMonthDashboardResponse(
  //     String isCurrentMonth) async {
  //   try {
  //     var response = await http.post(Uri.parse(Constant.CurrentMonthDashboard),
  //         body: json.encode({
  //           "UserID": GetStorage().read('UserID'),
  //           "UserType": GetStorage().read('UserType'),
  //           "isCurrentMonth": isCurrentMonth,
  //         }),
  //         headers: {
  //           'Content-Type': 'application/json'
  //         }).timeout(const Duration(seconds: 10));
  //
  //     if (kDebugMode) {
  //       print("CurrentMonthDashboardResponse: ${response.body}");
  //       print("request_params: ${json.encode({
  //             "UserID": GetStorage().read('UserID'),
  //             "UserType": GetStorage().read('UserType'),
  //             "isCurrentMonth": isCurrentMonth,
  //           })}");
  //     }
  //     final body = json.decode(response.body);
  //     if (response.statusCode == 200) {
  //       var user = CurrentMonthDashboardModel.fromJson(body);
  //       return user;
  //     } else {
  //       if (body['error'] != null && body['error'].isNotEmpty) {
  //         var user = CurrentMonthDashboardModel.fromJson(body);
  //         return user;
  //       } else {
  //         throw Exception('CurrentMonthDashboard Data Fail ');
  //       }
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print("Error: $e");
  //     }
  //     throw Exception('Failed to CurrentMonthDashboard Data : $e');
  //   }
  // }
  Future<CurrentMonthDashboardModel> currentMonthDashboardResponse(
    // String isCurrentMonth,
  ) async {
    try {
      // Build query parameters
      final queryParams = {
        "UserId": GetStorage().read('UserID').toString(),
        // "UserType": GetStorage().read('UserType').toString(),
        // "isCurrentMonth": isCurrentMonth,
      };

      // Build full URL with query string
      final uri = Uri.parse(
        Constant.CurrentMonthDashboard,
      ).replace(queryParameters: queryParams);

      // Perform GET request
      var response = await http
          .get(uri, headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("CurrentMonthDashboardResponse: ${response.body}");
        print("CurrentMonthDashboardResponse QueryParams: $uri");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        return CurrentMonthDashboardModel.fromJson(body);
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          return CurrentMonthDashboardModel.fromJson(body);
        } else {
          throw Exception('CurrentMonthDashboard Data Fail');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to CurrentMonthDashboard Data: $e');
    }
  }

  Future<VisitTypeModel> visitTypeListResponse() async {
    try {
      var response = await http
          .get(
            Uri.parse(Constant.GetVisitTypeList),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("VisitTypeListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = VisitTypeModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = VisitTypeModel.fromJson(body);
          return user;
        } else {
          throw Exception('Visit Type List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Visit Type Data : $e');
    }
  }

  Future<EmployeeListModel> employeeListResponse() async {
    try {
      var QueryParams = {"UserID": GetStorage().read('UserID')};
      var Url = Uri.parse(
        Constant.GET_MANAGER_EMPLOYEE_LIST,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.GET_MANAGER_EMPLOYEE_LIST,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("employeeListResponse: ${response.body}");
        print("employeeListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = EmployeeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = EmployeeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Employee List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Employee Data : $e');
    }
  }

  Future<ManagerAlongPersonModel> managerAlongPersonResponse() async {
    try {
      var response = await http
          .get(
            Uri.parse(Constant.GET_MANAGER_ALONG_USER_LIST),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("managerAlongPersonResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ManagerAlongPersonModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ManagerAlongPersonModel.fromJson(body);
          return user;
        } else {
          throw Exception('managerAlongPerson  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to managerAlongPersonData : $e');
    }
  }

  Future<BrandMasterListModel> brandMasterListResponse(String ItemID) async {
    try {
      final queryParams = {"ItemID": ItemID};
      var url = Uri.parse(
        Constant.GET_BRAND_LIST,
      ).replace(queryParameters: queryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.GET_BRAND_LIST,
            ).replace(queryParameters: queryParams),
            // body: json.encode({
            //   "ItemID": ItemID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("brandMasterListResponse: ${response.body}");
        print("brandMasterListResponse QueryParams : ${url}");
        // print("brandMasterListResponse request_ItemID: ${json.encode({
        //       "ItemID": ItemID,
        //     })}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = BrandMasterListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = BrandMasterListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Brand Brand Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Brand Data : $e');
    }
  }

  Future<CancelOrderModel> cancelOrderResponse(String OrderID) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.CANCEL_ORDER),
            body: json.encode({"OrderID": OrderID}),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("cancelOrderResponse: ${response.body}");
        print(
          "cancelOrderResponse request_ItemID: ${json.encode({"OrderID": OrderID})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CancelOrderModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CancelOrderModel.fromJson(body);
          return user;
        } else {
          throw Exception('Cancel Order Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Brand Data : $e');
    }
  }

  Future<ItemMasterListModel> itemMasterListResponse() async {
    try {
      var response = await http
          .get(
            Uri.parse(Constant.GET_ITEM_LIST),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("itemMasterListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ItemMasterListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ItemMasterListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Item Master Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Item Data : $e');
    }
  }

  Future<DistributorListModel> distributorUserListResponse() async {
    try {
      final queryParams = {"UserID": GetStorage().read('UserID').toString()};

      // Build full URL with query string
      final uri = Uri.parse(
        Constant.Distributor_list,
      ).replace(queryParameters: queryParams);

      var response = await http
          .get(
            Uri.parse(
              Constant.Distributor_list,
            ).replace(queryParameters: queryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("distributorUserListResponse: ${response.body}");
        print("distributorUserListResponse QueryParams : ${uri}");
        print(
          "distributorUserListResponse: ${json.encode({"UserID": GetStorage().read('UserID')})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DistributorListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DistributorListModel.fromJson(body);
          return user;
        } else {
          throw Exception('DistributorUserList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to DistributorUserList Data : $e');
    }
  }

  Future<AddVisitImageModel> addVisitImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
      var Url = Uri.parse("${Constant.VISIT_IMAGE_UPLOAD}/${id}");
      var response = await http.post(
        Uri.parse("${Constant.VISIT_IMAGE_UPLOAD}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddVisitImageModel.fromJson(body);
        print("addVisitImageResponse response + ${body}");
        print("addVisitImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddVisitImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddPaymentImageModel> addPaymentImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
        Uri.parse("${Constant.PAYMENT_IMAGE_UPLOAD}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddPaymentImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddPaymentImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddExpenseModel> addExpenseEntryResponse(
    String CustomerID,
    String ExpenseDate,
    String ExpenseTypeID,
    String ExpenseDetail,
    String Amount,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.ADD_EXPENSE),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "ExpenseDate": ExpenseDate,
              "ExpenseTypeID": ExpenseTypeID,
              "ExpenseDetail": ExpenseDetail,
              "Amount": Amount,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(Duration(seconds: 5));

      if (kDebugMode) {
        print(
          "addExpenseResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "ExpenseDate": ExpenseDate, "ExpenseTypeID": ExpenseTypeID, "ExpenseDetail": ExpenseDetail, "Amount": Amount})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddExpenseModel.fromJson(body);

        return user;
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
        var user = AddExpenseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addExpenseResponse Fail: $e');
    }
  }

  Future<AddPaymentModel> addPaymentEntryResponse(
    String CustomerID,
    String PaymentDate,
    String Amount,
    String Remarks,
    String PaymentMode,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.ADD_PAYMENT),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "PaymentDate": PaymentDate,
              "Amount": Amount,
              "Remarks": Remarks,
              "PaymentMode": PaymentMode,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print(
          "addExpenseResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "CustomerID": CustomerID, "PaymentDate": PaymentDate, "Amount": Amount, "Remarks": Remarks, "PaymentMode": PaymentMode})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPaymentModel.fromJson(body);

        return user;
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
        var user = AddPaymentModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addPaymentEntryResponse Fail: $e');
    }
  }

  Future<AddPaymentModel> editPaymentResponse(
    String PaymentID,
    String CustomerID,
    String PaymentDate,
    String Amount,
    String Remarks,
    String PaymentMode,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.EDIT_PAYMENT),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "PaymentID": PaymentID,
              "PaymentDate": PaymentDate,
              "Amount": Amount,
              "Remarks": Remarks,
              "PaymentMode": PaymentMode,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print(
          "editPaymentResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "CustomerID": CustomerID, "PaymentID": PaymentID, "PaymentDate": PaymentDate, "Amount": Amount, "Remarks": Remarks, "PaymentMode": PaymentMode})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddPaymentModel.fromJson(body);

        return user;
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
        var user = AddPaymentModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load editPaymentResponse Fail: $e');
    }
  }

  Future<AddExpenseModel> editExpenseEntryResponse(
    String ExpenseEntryID,
    String CustomerID,
    String ExpenseDate,
    String ExpenseTypeID,
    String ExpenseDetail,
    String Amount,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.EDIT_EXPENSE),
            body: json.encode({
              "userId": GetStorage().read('UserID'),
              "CustomerID": CustomerID,
              "ExpenseEntryID": ExpenseEntryID,
              "ExpenseDate": ExpenseDate,
              "ExpenseTypeID": ExpenseTypeID,
              "ExpenseDetail": ExpenseDetail,
              "Amount": Amount,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print(
          "addExpenseResponse: ${json.encode({"userId": GetStorage().read('UserID'), "CustomerID": CustomerID, "ExpenseDate": ExpenseDate, "ExpenseTypeID": ExpenseTypeID, "ExpenseDetail": ExpenseDetail, "Amount": Amount})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddExpenseModel.fromJson(body);

        return user;
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon: Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
        var user = AddExpenseModel.fromJson(body);
        return user;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to load addExpenseResponse Fail: $e');
    }
  }

  Future<AddExpenseImageModel> addExpenseEntryImage(
    File? data,
    String? ExpenseID,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var url = Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}");
      var response = await http.post(
        Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");
      print("url + ${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${ExpenseID}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddExpenseImageModel.fromJson(body);
        print("addExpenseEntryImage response + ${body}");
        print("addExpenseEntryImage response + ${url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddExpenseImageModel.fromJson(body);
          return user;
        } else {
          Get.snackbar(
            'Alert',
            AppStrings.NOT_DATA.toString(),
            mainButton: TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Close',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red,
          );
          var user = AddExpenseImageModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception(e);
    }
  }

  Future<AddFollowUpModel> addFollowUpResponse(
    String VisitEntryID,
    String Department,
    String PersonName,
    String FollowupDetails,
    String NextFollowupVisitDate,
    String Status,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.ADDFOLLOWLIST),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "VisitEntryID": VisitEntryID,
            "PersonName": PersonName,
            "FollowupDetails": FollowupDetails,
            "NextFollowupVisitDate": NextFollowupVisitDate,
            "Status": Status,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("Follow Up Response: ${response.body}");
      print(
        "Follow Up Response: ${json.encode({"UserID": GetStorage().read('UserID'), "VisitEntryID": VisitEntryID, "PersonName": PersonName, "FollowupDetails": FollowupDetails, "NextFollowupVisitDate": NextFollowupVisitDate, "Status": Status})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddFollowUpModel.fromJson(body);

        return user;
      } else {
        throw Exception('Follow Up Fail ');
      }
    }
  }

  Future<EditVisitFollowUpListModel> editVisitFollowUpResponse(
    String VisitEntryID,
    String Department,
    String PersonName,
    String FollowupDetails,
    String NextFollowupVisitDate,
    String Status,
    String VisitFollowupID,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.EDITFOLLOWLIST),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "VisitEntryID": VisitEntryID,
            "Department": Department,
            "PersonName": PersonName,
            "FollowupDetails": FollowupDetails,
            "NextFollowupVisitDate": NextFollowupVisitDate,
            "Status": Status,
            "VisitFollowupID": VisitFollowupID,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("Edit Follow List Response: ${response.body}");
      print(
        "Edit Follow List Response: ${json.encode({"UserID": GetStorage().read('UserID'), "VisitEntryID": VisitEntryID, "Department": Department, "PersonName": PersonName, "FollowupDetails": FollowupDetails, "NextFollowupVisitDate": NextFollowupVisitDate, "Status": Status, "VisitFollowupID": VisitFollowupID})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = EditVisitFollowUpListModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = EditVisitFollowUpListModel.fromJson(body);
        return user;
      } else {
        throw Exception('Edit Follow Fail');
      }
    }
  }

  Future<FollowUpListModel> followUpListResponse(String VisitEntryID) async {
    var QueryParams = {
      "UserID": GetStorage().read('UserID'),
      "VisitEntryID": VisitEntryID,
    };
    var Url = Uri.parse(
      Constant.GETFOLLOWLIST,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GETFOLLOWLIST,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "VisitEntryID": VisitEntryID
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("FollowUpListResponse: ${response.body}");
      print("FollowUpListResponse QueryParams : ${Url}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = FollowUpListModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = FollowUpListModel.fromJson(body);
        return user;
      } else {
        throw Exception('FollowUp List  Fail ');
      }
    }
  }

  Future<GetVisitListModel> visitMonthListResponse(
    String? Month,
    String? Year,
    String type,
  ) async {
    try {
      var QueryPramas = {
        "UserID": GetStorage().read('UserID'),
        "Month": Month,
        "Year": Year,
        "type": type,
      };
      var Url = Uri.parse(
        Constant.GET_VISIT,
      ).replace(queryParameters: QueryPramas);
      var response = await http
          .get(
            Uri.parse(Constant.GET_VISIT).replace(queryParameters: QueryPramas),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "Month": Month,
            //   "Year": Year,
            //   "type": type,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("VisitListResponse: ${response.body}");
        print("VisitListResponse QueryParams : ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetVisitListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetVisitListModel.fromJson(body);
          return user;
        } else {
          throw Exception('VisitListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to VisitListResponse Data : $e');
    }
  }

  Future<GetSalesModel> getSalesListResponse(
    String? Month,
    String? Year,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.GETSALESLIST),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "Month": Month,
              "Year": Year,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSalesModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSalesModel.fromJson(body);
          return user;
        } else {
          throw Exception('getSalesListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getSalesListResponse Data : $e');
    }
  }

  Future<ChangePasswordModel> changePasswordResponse(
    String OldPassword,
    String NewPassword,
    String ConfirmPassword,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.CHANGEPASSWORD),
            body: json.encode({
              'UserID': GetStorage().read('UserID'),
              'OldPassword': OldPassword,
              'NewPassword': NewPassword,
              'ConfirmPassword': ConfirmPassword,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("changePasswordResponse: ${response.body}");
        print(
          "changePasswordResponse: ${json.encode({'UserID': GetStorage().read('UserID'), 'OldPassword': OldPassword, 'NewPassword': NewPassword, 'ConfirmPassword': ConfirmPassword})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ChangePasswordModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ChangePasswordModel.fromJson(body);
          return user;
        } else {
          throw Exception('Password not changed');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Password  not changed Data : $e');
    }
  }

  Future<GetPaymentModel> getPaymentListResponse(
    String? Month,
    String? Year,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.GETPAYMENTLIST),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "Month": Month,
              "Year": Year,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('getPaymentListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getPaymentListResponse Data : $e');
    }
  }

  Future<SearchPaymentModel> searchPaymentResponse(
    String? FromDate,
    String? ToDate,
    String CustomerID,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.SEARCHPAYMENTLIST),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "FromDate": FromDate,
              "ToDate": ToDate,
              "CustomerID": CustomerID,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print(
          "SearchVisitListResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "FromDate": FromDate, "ToDate": ToDate, "CustomerID": CustomerID})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('searchPaymentResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to searchPaymentResponse Data : $e');
    }
  }

  Future<SearchSalesModel> searchSalesResponse(
    String? FromDate,
    String? ToDate,
    String CustomerID,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.SEARCHSALES),
            body: json.encode({
              "UserID": GetStorage().read('UserID'),
              "FromDate": FromDate,
              "ToDate": ToDate,
              "CustomerID": CustomerID,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print(
          "searchSalesResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "FromDate": FromDate, "ToDate": ToDate, "CustomerID": CustomerID})}",
        );
        print("searchSalesResponse_body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchSalesModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchSalesModel.fromJson(body);
          return user;
        } else {
          throw Exception('searchSalesResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to searchSalesResponse Data : $e');
    }
  }

  Future<SearchVisitModel> searchVisitsResponse(
    String? FromDate,
    String? ToDate,
    String CustomerID,
  ) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "FromDate": FromDate,
        "ToDate": ToDate,
        "CustomerID": CustomerID,
      };
      var Url = Uri.parse(
        Constant.SEARCH_VISIT,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.SEARCH_VISIT,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "FromDate": FromDate,
            //   "ToDate": ToDate,
            //   "CustomerID": CustomerID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("SearchVisitListResponse: ${response.body})}");
        print("SearchVisitListResponse: ${Url})}");
        print(
          "SearchVisitListResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "FromDate": FromDate, "ToDate": ToDate, "CustomerID": CustomerID})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchVisitModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchVisitModel.fromJson(body);
          return user;
        } else {
          throw Exception('SearchVisitListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to SearchVisitListResponse Data : $e');
    }
  }

  Future<UpdateVisitModel> updateVisitResponse(
    String VisitEntryID,
    String VisitDetails,
    String CustomerID,
    String ManagerUserID,
    String NextFollowupDate,
  ) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.UPDATE_VISIT),
            body: json.encode({
              "VisitEntryID": VisitEntryID,
              "VisitDetails": VisitDetails,
              "Lat": "${GetStorage().read('lat')}",
              "UserID": GetStorage().read('UserID'),
              "Long": "${GetStorage().read('long')}",
              "CustomerID": CustomerID,
              "NextFollowupDate": NextFollowupDate,
              // "ManagerUserID": ManagerUserID,
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("UpdateVisitResponse: ${response.body}");
        print(
          "updateVisitResponse request_params: ${json.encode({
            "VisitEntryID": VisitEntryID,
            "VisitDetails": VisitDetails,
            "Lat": "${GetStorage().read('lat')}",
            "UserID": GetStorage().read('UserID'),
            "Long": "${GetStorage().read('long')}",
            "CustomerID": CustomerID,
            "NextFollowupDate": NextFollowupDate,
            // "ManagerUserID": ManagerUserID,
          })}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = UpdateVisitModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = UpdateVisitModel.fromJson(body);
          return user;
        } else {
          throw Exception('UpdateVisitResponse Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to updateVisit Data : $e');
    }
  }

  Future<AddVisitModel> addVisitResponse(String VisitDetails) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.ADD_VISIT),
            body: json.encode({
              "userID": GetStorage().read('UserID'),
              // "visitTypeID": GetStorage().read('VisitTypeID'),
              "visitDetails": VisitDetails,
              "lat": "${GetStorage().read('lat')}",
              "long": "${GetStorage().read('long')}",
              "customerID": GetStorage().read('CustomerID'),
              // "managerUserID": GetStorage().read('ManagerUserID'),
              "createdBy": GetStorage().read('name'),
            }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("Response status Code : ${response.statusCode}");
        print(
          "AddVisitResponse: ${json.encode({
            "userID": GetStorage().read('UserID'),
            // "visitTypeID": GetStorage().read('VisitTypeID'),
            "visitDetails": VisitDetails,
            "lat": "${GetStorage().read('lat')}",
            "long": "${GetStorage().read('long')}",
            "customerID": GetStorage().read('CustomerID'),
            // "managerUserID": GetStorage().read('ManagerUserID'),
            "createdBy": GetStorage().read('name'),
          })}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddVisitModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddVisitModel.fromJson(body);

          return user;
        } else {
          throw Exception('Visit Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Visit Data : $e');
    }
  }

  Future<CustomerListModel> customerListResponse(String CompanyName) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "CustomerName": CompanyName,
      };
      var Url = Uri.parse(
        Constant.GetCustomerList,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.GetCustomerList,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "CustomerName": CompanyName,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("customerListResponse: ${response.body}");
        print("customerListResponse Url: ${Url}");
        print(
          "request_customer_params: ${json.encode({"UserID": GetStorage().read('UserID'), "CustomerName": CompanyName})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CustomerListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CustomerListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Customer List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Customer Data : $e');
    }
  }

  Future<CustomerDropdownModel> customerDropdownResponse() async {
    try {
      final queryParams = {"UserID": GetStorage().read('UserID')};
      var url = Uri.parse(
        Constant.CustomerDropdown,
      ).replace(queryParameters: queryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.CustomerDropdown,
            ).replace(queryParameters: queryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   // "CustomerName": CompanyName,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("customerDropdownResponse: ${response.body}");
        print("customerDropdownResponse QueryParams: ${url}");
        print(
          "customerDropdownResponse : ${json.encode({
            "UserID": GetStorage().read('UserID'),
            // "CustomerName": CompanyName,
          })}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CustomerDropdownModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CustomerDropdownModel.fromJson(body);
          return user;
        } else {
          throw Exception('customerDropdown  List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to customerDropdownResponse Data : $e');
    }
  }

  Future<SearchExpenseModel> searchExpenseResponse(
    String? FromDate,
    String? ToDate,
    String CustomerID,
  ) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "FromDate": FromDate,
        "ToDate": ToDate,
        "CustomerID": CustomerID,
      };
      var Url = Uri.parse(
        Constant.SEARCH_EXPENSE,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.SEARCH_EXPENSE,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "FromDate": FromDate,
            //   "ToDate": ToDate,
            //   "CustomerID": CustomerID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("SearchExpenseListResponse: ${response.body}");
        print("SearchExpenseListResponse: ${Url}");
        print(
          "SearchExpenseListResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "FromDate": FromDate, "ToDate": ToDate, "CustomerID": CustomerID})}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = SearchExpenseModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = SearchExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('SearchExpenseListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to SearchExpenseResponse Data : $e');
    }
  }

  Future<CityListModel> getCityListResponse(String StateID) async {
    var QueryParams = {"StateId": StateID};
    var Url = Uri.parse(
      Constant.CITY_LIST,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(Constant.CITY_LIST).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("cityListResponse: ${response.body}");
      print("cityListResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = CityListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = CityListModel.fromJson(body);
          return user;
        } else {
          throw Exception('city List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<StateListModel> getStateListResponse() async {
    var response = await http
        .get(
          Uri.parse(Constant.STATE_LIST),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("stateListResponse: ${response.body}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = StateListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = StateListModel.fromJson(body);
          return user;
        } else {
          throw Exception('state List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetExpenseListModel> expenseMonthListResponse(
    String? Month,
    String? Year,
  ) async {
    try {
      var QueryParams = {
        "UserID": GetStorage().read('UserID'),
        "Month": Month,
        "Year": Year,
      };
      var Url = Uri.parse(
        Constant.GET_EXPENSE,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.GET_EXPENSE,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "Month": Month,
            //   "Year": Year,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("ExpenseListResponse: ${response.body}");
        print("ExpenseListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetExpenseListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetExpenseListModel.fromJson(body);
          return user;
        } else {
          throw Exception('ExpenseListResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to ExpenseListResponse  : $e');
    }
  }

  Future<ViewPaymentModel> viewPaymentListResponse(String PaymentID) async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.VIEW_PAYMENT),
            body: json.encode({"PaymentID": PaymentID}),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("viewPaymentListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewPaymentModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewPaymentModel.fromJson(body);
          return user;
        } else {
          throw Exception('Payment List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Payment Data : $e');
    }
  }

  Future<ViewExpenseModel> viewExpenseListResponse(
    String ExpenseEntryID,
  ) async {
    try {
      var QueryParams = {"ExpenseEntryID": ExpenseEntryID};
      var Url = Uri.parse(
        Constant.VIEW_EXPENSE,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.VIEW_EXPENSE,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "ExpenseEntryID": ExpenseEntryID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("expenseListResponse: ${response.body}");
        print("expenseListResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewExpenseModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('Expense List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Expense Data : $e');
    }
  }

  Future<AddCustomerModel> addCustomerResponse(
    String CompanyName,
    String GSTNo,
    String Address,
    String StateID,
    String CityID,
    String Mobile,
    String Email,
    String CreditDays,
    String PinCode,
    String Bit,
  ) async {
    // String todayDate = DateFormat("yyy/MM/dd HH:mm:ss").format(DateTime.now());
    var response = await http
        .post(
          Uri.parse(Constant.ADD_CUSTOMER),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'CompanyName': CompanyName,
            'GSTNo': "${GSTNo}",
            'Address': Address,
            'StateID': StateID,
            'CityID': CityID,
            'Mobile': "${Mobile}",
            'Email': Email,
            // 'CreditDays': CreditDays,
            'PinCode': "${PinCode}",
            'Bit': Bit,
            "Lat": "${GetStorage().read('lat')}",
            "Long": '${GetStorage().read('long')}',
            // "InTime": todayDate,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addCustomerResponse: ${response.body}");
      print(
        " addCustomerResponse request_params : ${json.encode({
          'UserID': GetStorage().read('UserID'),
          'CompanyName': CompanyName,
          'GSTNo': "${GSTNo}",
          'Address': Address,
          'StateID': StateID,
          'CityID': CityID,
          'Mobile': "${Mobile}",
          'Email': Email,
          // 'CreditDays': CreditDays,
          'PinCode': "${PinCode}",
          'Bit': Bit,
          "Lat": "${GetStorage().read('lat')}",
          "Long": '${GetStorage().read('long')}',
          // "InTime": todayDate,
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddCustomerModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddCustomerModel.fromJson(body);
          return user;
        } else {
          throw Exception('add Customer failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddCustomerModel> editCustomerResponse(
    String CompanyID,
    String CompanyName,
    String GSTNo,
    String Address,
    String StateID,
    String CityID,
    String Mobile,
    String Email,
    String CreditDays,
    String PinCode,
    String Bit,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.EDIT_CUSTOMER),
          body: json.encode({
            'UserID': GetStorage().read('UserID'),
            'CompanyName': CompanyName,
            'CompanyID': CompanyID,
            'GSTNo': GSTNo,
            'Address': Address,
            'StateID': StateID,
            'CityID': CityID,
            'Mobile': Mobile,
            'Email': Email,
            // 'CreditDays': CreditDays,
            'PinCode': PinCode,
            'Bit': Bit,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("editCustomerResponse: ${response.body}");
      print(
        "editCustomerResponse req_Response: ${json.encode({
          'UserID': GetStorage().read('UserID'),
          'CompanyName': CompanyName,
          'CompanyID': CompanyID,
          'GSTNo': GSTNo,
          'Address': Address,
          'StateID': StateID,
          'CityID': CityID,
          'Mobile': Mobile,
          'Email': Email,
          // 'CreditDays': CreditDays,
          'PinCode': PinCode,
          'Bit': Bit,
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddCustomerModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddCustomerModel.fromJson(body);
          return user;
        } else {
          throw Exception('edit Customer failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ViewCustomerListModel> viewCustomerListResponse(
    String CompanyID,
  ) async {
    try {
      var QueryParams = {"CompanyID": CompanyID};
      var url = Uri.parse(
        Constant.VIEW_CUSTOMER,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.VIEW_CUSTOMER,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "CompanyID": CompanyID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("viewCustomerListResponse: ${response.body}");
        print("viewCustomerListResponse QueryParams: ${url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ViewCustomerListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ViewCustomerListModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewCustomerList Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Customer Data : $e');
    }
  }

  Future<AddOrderModel> editRequirementsResponse(
    String OrderDate,
    String DeliveryDate,
    String Remarks,
    String TotalAmount,
    // String OrderDetailsJson,
    List<Map<String, dynamic>> OrderDetailsJson,
    String OrderID,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.EDIT_ORDER),
          body: json.encode({
            "OrderID": OrderID,
            "UserID": GetStorage().read('UserID'),
            "CustomerID": GetStorage().read('CustomerID'),
            "DistributorUserID": GetStorage().read('DistributorUserID'),
            "OrderDate": OrderDate,
            "DeliveryDate": DeliveryDate,
            "Remarks": Remarks,
            "TotalAmount": TotalAmount,
            "OrderDetailsJson": OrderDetailsJson,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print(
        "EditRequirementsResponse: ${json.encode({"OrderID": OrderID, "UserID": GetStorage().read('UserID'), "CustomerID": GetStorage().read('CustomerID'), "DistributorUserID": GetStorage().read('DistributorUserID'), "OrderDate": OrderDate, "DeliveryDate": DeliveryDate, "Remarks": Remarks, "TotalAmount": TotalAmount, "OrderDetailsJson": OrderDetailsJson})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddOrderModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('EditRequirementsResponse Fail ');
      }
    }
  }

  Future<AddOrderImageModel> addOrderImage(
    File? data,
    String? orderEntryID,
  ) async {
    print("File path: ${data?.path}");
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };

      var response = await http.post(
        Uri.parse("${Constant.ADD_EXPENSE_IMAGE_UPLOAD}/${orderEntryID}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddOrderImageModel.fromJson(body);
        print("response + ${body}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddOrderImageModel.fromJson(body);
          return user;
        } else {
          throw Exception(e);
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<SearchOrderModel> searchRequirementsResponse(
    String? FromDate,
    String? ToDate,
  ) async {
    var QueryParams = {
      "UserID": GetStorage().read('UserID'),
      "UserType": GetStorage().read('UserType'),
      "FromDate": FromDate,
      "ToDate": ToDate,
      "CustomerID": GetStorage().read('CustomerID'),
    };
    var Url = Uri.parse(
      Constant.SEARCH_ORDER,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.SEARCH_ORDER,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "UserType": GetStorage().read('UserType'),
          //   "FromDate": FromDate,
          //   "ToDate": ToDate,
          //   "CustomerID": GetStorage().read('CustomerID'),
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("SearchRequirementsListResponse: ${response.body}");
      print("SearchRequirementsListResponse: ${Url}");
      print(
        "SearchRequirementsListResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "UserType": GetStorage().read('UserType'), "FromDate": FromDate, "ToDate": ToDate, "CustomerID": GetStorage().read('CustomerID')})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = SearchOrderModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = SearchOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('SearchRequirementsListResponse List  Fail ');
      }
    }
  }

  Future<GetOrderListModel> getRequirementsResponse(
    String? Month,
    String? Year,
    String? OrderTodayDate,
  ) async {
    final dateFormatter = DateFormat('yyyy-MM-dd');
    // Format current date for DateController
    DateController.text = dateFormatter.format(DateTime.now());
    var QueryParameters = {
      "UserID": GetStorage().read('UserID'),
      "UserType": GetStorage().read('UserType'),
      "Month": Month,
      "Year": Year,
      if (GetStorage().read("dateOrder") == true)
        'OrderTodayDate': DateController.text,
    };
    var url = Uri.parse(
      Constant.GET_ORDER,
    ).replace(queryParameters: QueryParameters);
    var response = await http
        .get(
          Uri.parse(
            Constant.GET_ORDER,
          ).replace(queryParameters: QueryParameters),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   "UserType": GetStorage().read('UserType'),
          //   "Month": Month,
          //   "Year": Year,
          //   if (GetStorage().read("dateOrder") == true)
          //     'OrderTodayDate': DateController.text,
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getRequirementsResponse: ${response.body}");
      print("getRequirementsResponse QueryParameters: ${url}");
      print(
        "getRequirementsResponse request_params: ${json.encode({"UserID": GetStorage().read('UserID'), "UserType": GetStorage().read('UserType'), "Month": Month, "Year": Year, if (GetStorage().read("dateOrder") == true) 'OrderTodayDate': DateController.text})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetOrderListModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetOrderListModel.fromJson(body);
        return user;
      } else {
        throw Exception('getRequirementsResponse List  Fail ');
      }
    }
  }

  Future<AddOrderModel> addRequirementsResponse(
    String OrderDate,
    String DeliveryDate,
    String Remarks,
    String TotalAmount,
    List<Map<String, dynamic>> OrderDetailsJson,
    //String OrderDetailsJson,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.ADD_ORDER),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "CustomerID": GetStorage().read('CustomerID'),
            "DistributorUserID": GetStorage().read('DistributorUserID'),
            "OrderDate": OrderDate,
            "DeliveryDate": DeliveryDate,
            "Remarks": Remarks,
            "TotalAmount": TotalAmount,
            "OrderDetailsJson": OrderDetailsJson,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print(
        "AddRequirementsResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "CustomerID": GetStorage().read('CustomerID'), "DistributorUserID": GetStorage().read('DistributorUserID'), "OrderDate": OrderDate, "DeliveryDate": DeliveryDate, "Remarks": Remarks, "TotalAmount": TotalAmount, "OrderDetailsJson": OrderDetailsJson})}",
      );
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddOrderModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddOrderModel.fromJson(body);
        return user;
      } else {
        throw Exception('AddRequirementsResponse Fail ');
      }
    }
  }

  Future<viewOrderModel> viewRequirements(String OrderID) async {
    var QueryParams = {"OrderID": OrderID};
    var url = Uri.parse(
      Constant.VIEW_ORDER,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(Constant.VIEW_ORDER).replace(queryParameters: QueryParams),
          // body: json.encode({"OrderID": OrderID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewRequirements ${response.body}");
      print("viewRequirements ${url}");
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = viewOrderModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = viewOrderModel.fromJson(body);
          return user;
        } else {
          throw Exception('ViewRequirements fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteExpenseModel> deleteExpense(String ExpenseEntryID) async {
    var Url = Uri.parse(Constant.DELETE_EXPENSE);
    var response = await http
        .post(
          Uri.parse(Constant.DELETE_EXPENSE),
          body: json.encode({"ExpenseEntryID": ExpenseEntryID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("delete Expense ${response.body}");
      print("delete Expense ${Url}");
      print(
        "request_params  ${json.encode({"ExpenseEntryID": ExpenseEntryID})}",
      );
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DeleteExpenseModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DeleteExpenseModel.fromJson(body);
          return user;
        } else {
          throw Exception('delete Expense');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetExpenseTypeListModel> expenseTypeListResponse() async {
    try {
      var response = await http
          .get(
            Uri.parse(Constant.EXPENSE_MASTER),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("expenseTypeListResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetExpenseTypeListModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetExpenseTypeListModel.fromJson(body);
          return user;
        } else {
          throw Exception('Expense Type List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to Expense Type Data : $e');
    }
  }

  Future<PreviousMonthDashboardModel> previousMonthDashboardResponse() async {
    try {
      var response = await http
          .post(
            Uri.parse(Constant.PreviousMonthDashboard),
            body: json.encode({"UserID": GetStorage().read('UserID')}),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("PreviousMonthDashboardResponse: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = PreviousMonthDashboardModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = PreviousMonthDashboardModel.fromJson(body);
          return user;
        } else {
          throw Exception('PreviousMonthDashboardResponse Data Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to PreviousMonthDashboardResponse Data : $e');
    }
  }

  Future<CurrentLocationModel> currentLocationResponse() async {
    var response = await http
        .post(
          Uri.parse(Constant.CurrentLocation),
          body: json.encode({
            "UserID": GetStorage().read('UserID'),
            "Lat": "${GetStorage().read('lat')}",
            "Long": "${GetStorage().read('long')}",
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("currentLocationResponse: ${response.body}");
      print(
        "currentLocationResponse: ${json.encode({"UserID": GetStorage().read('UserID'), "Lat": "${GetStorage().read('lat')}", "Long": "${GetStorage().read('long')}"})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = CurrentLocationModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = CurrentLocationModel.fromJson(body);
        return user;
      } else {
        throw Exception('CurrentLocationResponse Fail ');
      }
    }
  }

  Future<GoogleMapsModel> googleLocationResponse(String EmployeeID) async {
    try {
      // Determine the UserID to send based on UserType
      String userID;
      if (GetStorage().read("UserType") == "1") {
        userID = EmployeeID; // Use provided EmployeeID for UserType 2
      } else {
        userID = GetStorage().read('UserID'); // Default to stored UserID
      }

      // If UserType is 2 and EmployeeID is empty or null, fetch all users
      // Assuming API handles empty UserID to return all users' locations
      var Url = Uri.parse(Constant.GET_UserCURRENT_LOCATION);
      var QueryParams = {
        "UserID": userID.isEmpty
            ? ""
            : userID, // Send empty string for all users
      };

      var response = await http
          .get(
            Uri.parse(
              Constant.GET_UserCURRENT_LOCATION,
            ).replace(queryParameters: QueryParams),
            // body: requestBody,
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(
            const Duration(seconds: 10),
          ); // Reduced timeout for practicality

      if (kDebugMode) {
        print("googleLocationResponse request_params --> $Url");
        print("googleLocationResponse: ${response.body}");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = GoogleMapsModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GoogleMapsModel.fromJson(body);
          return user;
        } else {
          throw Exception(
            'googleLocationResponse Failed: ${response.statusCode}',
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("googleLocationResponse Error: $e");
      }
      throw Exception('googleLocationResponse Failed: $e');
    }
  }

  Future<GetBitModel> getBitResponse() async {
    var queryParams = {"UserID": GetStorage().read('UserID')};
    final uri = Uri.parse(
      Constant.GetBitList,
    ).replace(queryParameters: queryParams);
    var response = await http
        .get(
          Uri.parse(Constant.GetBitList).replace(queryParameters: queryParams),

          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   // "Lat": GetStorage().read('lat'),
          //   // "Long": GetStorage().read('long'),
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getBitResponse: ${response.body}");
      print("getBitResponse: ${uri}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetBitModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetBitModel.fromJson(body);
        return user;
      } else {
        throw Exception('getBitResponse Fail ');
      }
    }
  }

  Future<GetCompanyByBitListModel> getCompanyByBitResponse(String Bit) async {
    var queryParams = {
      "UserID": GetStorage().read('UserID'),
      "Bit": Bit, // Use the passed parameter directly
    };
    var uri = Uri.parse(
      Constant.CurrentMonthDashboard,
    ).replace(queryParameters: queryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetCompanyByBitList,
          ).replace(queryParameters: queryParams),
          // body: json.encode({
          //   "UserID": GetStorage().read('UserID'),
          //   // "Lat": GetStorage().read('lat'),
          //   // "Long": GetStorage().read('long'),
          //   // "Bit":GetStorage().read('Bit'),
          //   "Bit": Bit, // Use the passed parameter directly
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getCompanyByBitResponse: ${response.body}");
      print("getCompanyByBitResponse: ${uri}");
      print(
        "getCompanyByBitResponse: ${json.encode({
          "UserID": GetStorage().read('UserID'),
          // "Lat": GetStorage().read('lat'),
          // "Long": GetStorage().read('long'),
          // "Bit":GetStorage().read('Bit'),
          "Bit": Bit, // Use the passed parameter directly
        })}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetCompanyByBitListModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetCompanyByBitListModel.fromJson(body);
        return user;
      } else {
        throw Exception('getCompanyByBitResponse Fail ');
      }
    }
  }

  Future<Uint8List> fetchSalesReturnPdf(String id) async {
    final response = await http
        .get(
          Uri.parse("${Constant.API_PDF_URL}/OrderMasters/GenerateReport/$id"),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      print("Done generating PDF data");
      print("fetchSalesReturnPdf Response body: ${response.body}");
      print("fetchSalesReturnPdf Response headers: ${response.headers}");
      print(
        "fetchSalesReturnPdf Response API_PDF_URL: ${Constant.API_PDF_URL}/OrderMasters/GenerateReport/$id",
      );

      return response.bodyBytes;
    } else {
      throw Exception(
        "Failed to load salesOrder document PDF: ${response.statusCode}",
      );
    }
  }

  Future<OrderbyDistributorModel> getOrderByDistributorList(
    String DistributorUserID,
    String FromDate,
    String ToDate,
  ) async {
    var QueryParams = {
      "UserId": GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
      "DistributorUserID": DistributorUserID,
      "FromDate": FromDate,
      "ToDate": ToDate,
    };
    var Url = Uri.parse(
      Constant.OrderbyDistributor,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.OrderbyDistributor,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserId":
          //       GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
          //   "DistributorUserID": DistributorUserID,
          //   "FromDate": FromDate,
          //   "ToDate": ToDate,
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("orderByDistributorList response ${response.body}");
      print("orderByDistributorList response ${Url}");
      print(
        "orderByDistributorList response ${json.encode({"UserId": GetStorage().read('employeeid') ?? GetStorage().read("UserID"), "DistributorUserID": DistributorUserID, "FromDate": FromDate, "ToDate": ToDate})}",
      );
    }

    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = OrderbyDistributorModel.fromJson(body);

        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = OrderbyDistributorModel.fromJson(body);
          return user;
        } else {
          throw Exception('orderByDistributorList fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DistributorByUserModel> getDistributorByUserResponse(
    String employeeId,
  ) async {
    try {
      var QueryParams = {"UserID": employeeId};
      var Url = Uri.parse(
        Constant.DistributorByUser,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.DistributorByUser,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": employeeId,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print("getDistributorByUserResponse: ${response.body}");
        print("getDistributorByUserResponse: ${Url}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = DistributorByUserModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = DistributorByUserModel.fromJson(body);
          return user;
        } else {
          throw Exception('getDistributorByUserResponse Fail');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to fetch distributors: $e');
    }
  }

  Future<Uint8List> oderDistributorPrintResponse(
    String distributorComID,
    String FromDate,
  ) async {
    // Format today's date as dd/MM/yyyy
    String todayDate = DateFormat("dd/MM/yyyy").format(DateTime.now());

    // Prepare request body
    var bodyData = {
      "UserID": GetStorage().read('employeeid') ?? GetStorage().read("UserID"),
      "DistributorComID": distributorComID,
      "FromDate": FromDate,
    };

    // API call
    var response = await http
        .post(
          Uri.parse("${Constant.API_PDF_URL}/Reports/GenerateReport"),
          body: json.encode(bodyData),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(Duration(seconds: 30));

    // Debug logs
    if (kDebugMode) {
      print("📤 Request Body Sent: ${json.encode(bodyData)}");
      print("📥 Response status: ${response.statusCode}");
      print("📑 Response headers: ${response.headers}");
    }

    // Check if response is valid PDF
    if (response.statusCode == 200 &&
        response.bodyBytes.isNotEmpty &&
        response.headers['content-type']?.contains('application/pdf') == true) {
      print("✅ PDF generated successfully");
      return response.bodyBytes;
    } else {
      // Build error message with API response
      // String errorMessage =
      //     "❌ Failed to load Distributor PDF: Status ${response.statusCode}";
      try {
        final body = json.decode(response.body);
        if (body['message'] != null) {
          // errorMessage += ", Message: ${body['message']}";
        }
      } catch (_) {
        // errorMessage += ", Body: ${response.body}";
      }
      throw Exception(e);
    }
  }

  Future<CustomerLocationModel> googleCustomerLocationResponse(
    String UserID,
  ) async {
    var QueryParams = {"UserID": UserID};
    var Url = Uri.parse(
      Constant.CustomerLocation,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.CustomerLocation,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({
          //   "UserID": UserID,
          //   // "UserID": GetStorage().read("UserType") == "2"
          //   //     ? EmployeeID
          //   //     : GetStorage().read('UserID'),
          // }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("googleCustomerLocationResponse: ${response.body}");
      print("googleCustomerLocationResponse: ${Url}");
      print(
        "CustomerGoogleLocationResponse request_params -->${json.encode({
          "UserID": UserID,
          // "UserID": GetStorage().read("UserType") == "2"
          //     ? EmployeeID
          //     : GetStorage().read('UserID'),
        })}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = CustomerLocationModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = CustomerLocationModel.fromJson(body);
        return user;
      } else {
        throw Exception('googleCustomerLocationResponse Fail ');
      }
    }
  }

  Future<AddComplainModel> addComplainResponse(
    String complainId,
    String complainNo,
    int serviceId,
    String complainDate,
    String address,
    String mobileNo,
    String customerName,
    String serialNo,
    int itemID,
    String otherProblem,
    String remarks,
  ) async {
    // String todayDate = DateFormat("yyy/MM/dd HH:mm:ss").format(DateTime.now());
    var response = await http
        .post(
          Uri.parse(Constant.AddComplain),
          body: json.encode({
            "complainId": complainId,
            "complainNo": complainNo,
            "serviceId": serviceId,
            "complainDate": complainDate,
            "address": address,
            "mobileNo": mobileNo,
            "customerName": customerName,
            "serialNo": serialNo,
            "itemID": itemID,
            "otherProblem": otherProblem,
            "remarks": remarks,
            "crby": GetStorage().read("name"),
            "userId": GetStorage().read('UserID'),
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addComplainResponse: ${response.body}");
      print(
        " addComplainResponse request_params : ${json.encode({
          "complainId": complainId,
          "complainNo": complainNo,
          "serviceId": serviceId,
          "complainDate": complainDate,
          "address": address,
          "mobileNo": mobileNo,
          "customerName": customerName,
          "serialNo": serialNo,
          "itemID": itemID,
          "otherProblem": otherProblem,
          "remarks": remarks,
          "crby": GetStorage().read("name"),
          "userId": GetStorage().read('UserID'),
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddComplainModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddComplainModel.fromJson(body);
          return user;
        } else {
          throw Exception('add Complain  failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddComplainModel> editComplainResponse(
      String complainId,
      String complainNo,
      int serviceId,
      String complainDate,
      String address,
      String mobileNo,
      String customerName,
      String serialNo,
      int itemID,
      String otherProblem,
      String remarks,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateComplain),
          body: json.encode({
            "complainId": complainId,
            "complainNo": complainNo,
            "serviceId": serviceId,
            "complainDate": complainDate,
            "address": address,
            "mobileNo": mobileNo,
            "customerName": customerName,
            "serialNo": serialNo,
            "itemID": itemID,
            "otherProblem": otherProblem,
            "remarks": remarks,
            "crby": GetStorage().read("name"),
            "userId": GetStorage().read('UserID'),
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("editComplainResponse: ${response.body}");
      print(
        "editComplainResponse req_Response: ${json.encode({
          "complainId": complainId,
          "complainNo": complainNo,
          "serviceId": serviceId,
          "complainDate": complainDate,
          "address": address,
          "mobileNo": mobileNo,
          "customerName": customerName,
          "serialNo": serialNo,
          "itemID": itemID,
          "otherProblem": otherProblem,
          "remarks": remarks,
          "crby": GetStorage().read("name"),
          "userId": GetStorage().read('UserID'),
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddComplainModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddComplainModel.fromJson(body);
          return user;
        } else {
          throw Exception('edit Complain failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllCompanyModel> getAllCompanyResponse() async {
    var QueryParams = {"Start": "0", "Length": "100000"};
    var Url = Uri.parse(
      Constant.GetAllCompany,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllCompany,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllCompanyResponse: ${response.body}");
      print("getAllCompanyResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllCompanyModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllCompanyModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAllCompany List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllComplainTypeModel> getAllComplainTypeResponse() async {
    var QueryParams = {"Start": "0", "Length": "100000"};
    var Url = Uri.parse(
      Constant.GetAllComplainType,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllComplainType,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllComplainTypeResponse: ${response.body}");
      print("getAllComplainTypeResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllComplainTypeModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllComplainTypeModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAllComplainType List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetComplainDataModel> getComplainDataResponse(String ComId) async {
    var QueryParams = {"ComId": ComId};
    var Url = Uri.parse(
      Constant.GetComplainData,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetComplainData,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getComplainDataResponse: ${response.body}");
      print("getComplainDataResponse URl: ${Url}");
      print("getComplainDataResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetComplainDataModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetComplainDataModel.fromJson(body);
          return user;
        } else {
          throw Exception('getComplainData List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllComplainRegistrationModel> getComplainRegistrationResponse(
    String SearchKeyword,
    String TodayComplain,
    String OverdueComplain,
    String TodaySolveComplain,
    String Status,
  ) async {
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Start":"0",
      "Length":"100000",
      if (GetStorage().read("todayComplain") == true)
        "TodayComplain": todayDate,

      if (GetStorage().read("overDueDate") == true)
        "OverdueComplain": todayDate,

      if (GetStorage().read("todaySolve") == true)
        "TodaySolveComplain": todayDate,
      "UserID": GetStorage().read('UserID'),
      "Status": Status,
    };
    var Url = Uri.parse(
      Constant.GetAllComplainRegistration,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllComplainRegistration,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getComplainRegistrationResponse: ${response.body}");
      print("getComplainRegistrationResponse: ${Url}");
      print("getComplainRegistrationResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllComplainRegistrationModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllComplainRegistrationModel.fromJson(body);
          return user;
        } else {
          throw Exception('getComplainRegistration List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetComplainByIDModel> viewComplainByIDResponse(
    String ComplainId,
  ) async {
    var QueryParams = {"ComplainId": ComplainId};
    var Url = Uri.parse(
      Constant.GetComplainByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetComplainByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewComplainByIDResponse: ${response.body}");
      print("viewComplainByIDResponse: ${Url}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetComplainByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetComplainByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewComplainByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetComplainDataByContactNoModel> getComplainDataByContactNoResponse(
    String ContactNo,
  ) async {
    var QueryParams = {"ContactNo": ContactNo};
    var Url = Uri.parse(
      Constant.GetComplainDataByContactNo,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetComplainDataByContactNo,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getComplainDataByContactNoResponse: ${response.body}");
      print("getComplainDataByContactNoResponse: ${Url}");
      print("getComplainDataByContactNoResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetComplainDataByContactNoModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetComplainDataByContactNoModel.fromJson(body);
          return user;
        } else {
          throw Exception('getComplainDataByContactNo List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteComplainModel> deleteComplainResponse(String complainId) async {
    var response = await http
        .post(
          Uri.parse(Constant.DeleteComplain),
          body: json.encode({"complainId": complainId}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteComplainResponse: ${response.body}");
      print(
        "deleteComplainResponse: ${json.encode({"complainId": complainId})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteComplainModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteComplainModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteComplain Fail ');
      }
    }
  }

  Future<GetAllUserModel> getAllUserResponse() async {
    var QueryParams = {
      // "SearchKeyword": SearchKeyword,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(Constant.GetAllUser);
    var response = await http
        .get(
          Uri.parse(Constant.GetAllUser),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllUserResponse: ${response.body}");
      print("getAllUserResponse: ${Url}");
      print("getAllUserResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllUserModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllUserModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAllUserResponse List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllPackageModel> getAllPackageResponse() async {
    var QueryParams = {
      // "SearchKeyword": SearchKeyword,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(Constant.GetAllPackage);
    var response = await http
        .get(
          Uri.parse(Constant.GetAllPackage),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllPackageResponse: ${response.body}");
      print("getAllPackageResponse: ${Url}");
      print("getAllPackageResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllPackageModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllPackageModel.fromJson(body);
          return user;
        } else {
          throw Exception('getAllPackageResponse List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAssignByIDModel> viewAssignByIDResponse(String ComplainId) async {
    var QueryParams = {
      "complainId": ComplainId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetAssignByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAssignByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewAssignByIDResponse: ${response.body}");
      print("viewAssignByIDResponse: ${Url}");
      print("viewAssignByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAssignByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAssignByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewAssignByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddAssignModel> addAssignResponse(
    String complainId,
    String assignUserId,
    String assigneDate,
    String assigneRemarks,
    String packageId,
    String packageCharges,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateAssign),
          body: json.encode({
            "complainId": complainId,
            "assignUserId": assignUserId,
            "assigneDate": assigneDate,
            "assigneRemarks": assigneRemarks,
            "packageId": packageId,
            "packageCharges": packageCharges,
            // "Lat": GetStorage().read('lat'),
            // "Long": GetStorage().read('long'),
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addAssignResponse: ${response.body}");
      print(
        "addAssignResponse req_Response: ${json.encode({
          "complainId": complainId,
          "assignUserId": assignUserId,
          "assigneDate": assigneDate,
          "assigneRemarks": assigneRemarks,
          "packageId": packageId,
          "packageCharges": packageCharges,
          // "Lat": GetStorage().read('lat'),
          // "Long": GetStorage().read('long'),
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddAssignModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddAssignModel.fromJson(body);
          return user;
        } else {
          throw Exception('add AssignResponse failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddSolveModel> addSolveResponse(
    String complainId,
    String userId,
    String solveDate,
    String remarks,
    String total,
    String serviceCharges,
    String generalDiscount,
    String roundOf,
    String roundOfAmt,
    String grandTotal,
    String receivedAmt,
    String remainingAmt,
    List<Map<String, dynamic>> complainAssignDetailsJson,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.Solve),
          body: json.encode({
            "complainId": complainId,
            "userId": userId,
            "solveDate": solveDate,
            "remarks": remarks,
            "total": total,
            "serviceCharges": serviceCharges,
            "generalDiscount": generalDiscount,
            "roundOf": roundOf,
            "roundOfAmt": roundOf,
            "grandTotal": grandTotal,
            "receivedAmt": receivedAmt,
            "remainingAmt": remainingAmt,
            "Lat": GetStorage().read('lat').toString(),
            "Long": GetStorage().read('long').toString(),
            "complainAssignDetailsJson": complainAssignDetailsJson,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("add Solve Response: ${response.body}");
      print(
        "add Solve Response: ${json.encode({"complainId": complainId, "userId": userId, "solveDate": solveDate, "remarks": remarks, "total": total, "serviceCharges": serviceCharges, "generalDiscount": generalDiscount, "roundOf": roundOf, "roundOfAmt": roundOf, "grandTotal": grandTotal, "receivedAmt": receivedAmt, "remainingAmt": remainingAmt, "Lat": GetStorage().read('lat').toString(), "Long": GetStorage().read('long').toString(), "complainAssignDetailsJson": complainAssignDetailsJson})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddSolveModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddSolveModel.fromJson(body);

        return user;
      } else {
        throw Exception('add Solve  Fail ');
      }
    }
  }

  Future<GetSolveByIDModel> viewSolveByIDResponse(String ComplainId) async {
    var QueryParams = {
      "complainId": ComplainId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetSolveByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetSolveByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewSolveByIDResponse: ${response.body}");
      print("viewSolveByIDResponse: ${Url}");
      print("viewSolveByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSolveByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSolveByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewSolveByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<BrandModel> getBrandResponse(String ItemID) async {
    var QueryParams = {
      "ItemID": ItemID,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(Constant.Brand).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(Constant.Brand).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getBrandResponse: ${response.body}");
      print("getBrandResponse: ${Url}");
      print("getBrandResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = BrandModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = BrandModel.fromJson(body);
          return user;
        } else {
          throw Exception('getBrand List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ItemModel> getItemResponse() async {
    var QueryParams = {
      // "ItemID": ItemID,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(Constant.Item);
    var response = await http
        .get(
          Uri.parse(Constant.Item),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getItemResponse: ${response.body}");
      print("getItemResponse: ${Url}");
      print("getItemResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ItemModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ItemModel.fromJson(body);
          return user;
        } else {
          throw Exception('getItem List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddContractModel> addContractResponse(
    String contractId,
    String contractNo,
    String contractDate,
    String comId,
    String address,
    String purchaseDate,
    String cp1,
    String cn,
    String amcType,
    String paymentTerms,
    String priceTermsAndCondID,
    String gst,
    String totalAmount,
    String remarks,
    String cgstamt,
    String sgstamt,
    String igstamt,
    String total,
    String crby,
    String status,
    List<Map<String, dynamic>> contractRegistrationChilds,
    List<Map<String, dynamic>> cPriceTermsAndCondChilds,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddContract),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "contractId": contractId,
            "contractNo": contractNo,
            "contractDate": contractDate,
            "comId": comId,
            "address": address,
            "purchaseDate": purchaseDate,
            "cp1": cp1,
            "cn": cn,
            "amcType": amcType,
            "paymentTerms": paymentTerms,
            "priceTermsAndCondID": priceTermsAndCondID,
            "gst": gst,
            "totalAmount": totalAmount,
            "remarks": remarks,
            "cgstamt": cgstamt,
            "sgstamt": sgstamt,
            "igstamt": igstamt,
            "total": total,
            "crby": crby,
            "status": status,
            "contractRegistrationChilds": contractRegistrationChilds,
            "cPriceTermsAndCondChilds": cPriceTermsAndCondChilds,
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Add Contract Response: ${response.body}");
      print(
        "Add Contract Request Payload: ${json.encode({"contractId": contractId, "contractNo": contractNo, "contractDate": contractDate, "comId": comId, "address": address, "purchaseDate": purchaseDate, "cp1": cp1, "cn": cn, "amcType": amcType, "paymentTerms": paymentTerms, "priceTermsAndCondID": priceTermsAndCondID, "gst": gst, "totalAmount": totalAmount, "remarks": remarks, "cgstamt": cgstamt, "sgstamt": sgstamt, "igstamt": igstamt, "total": total, "crby": crby, "status": status})}",
      );
      print(
        "Add Contract Request Payload cPriceTermsAndCondChilds: ${json.encode({"cPriceTermsAndCondChilds": cPriceTermsAndCondChilds})}",
      );
      print(
        "Add Contract Request Payload contractRegistrationChilds : ${json.encode({"contractRegistrationChilds": contractRegistrationChilds})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddContractModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddContractModel.fromJson(body);
      } else {
        throw Exception('Add Contract Failed');
      }
    }
  }

  Future<AddContractModel> editContractResponse(
    String contractId,
    String contractNo,
    String contractDate,
    String comId,
    String address,
    String purchaseDate,
    String cp1,
    String cn,
    String amcType,
    String paymentTerms,
    String priceTermsAndCondID,
    String gst,
    String totalAmount,
    String remarks,
    String cgstamt,
    String sgstamt,
    String igstamt,
    String total,
    String crby,
    String status,
    List<Map<String, dynamic>> contractRegistrationChilds,
    List<Map<String, dynamic>> cPriceTermsAndCondChilds,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateContract),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "contractId": contractId,
            "contractNo": contractNo,
            "contractDate": contractDate,
            "comId": comId,
            "address": address,
            "purchaseDate": purchaseDate,
            "cp1": cp1,
            "cn": cn,
            "amcType": amcType,
            "paymentTerms": paymentTerms,
            "priceTermsAndCondID": priceTermsAndCondID,
            "gst": gst,
            "totalAmount": totalAmount,
            "remarks": remarks,
            "cgstamt": cgstamt,
            "sgstamt": sgstamt,
            "igstamt": igstamt,
            "total": total,
            "crby": crby,
            "status": status,
            "contractRegistrationChilds": contractRegistrationChilds,
            "cPriceTermsAndCondChilds": cPriceTermsAndCondChilds,
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Edit Contract Response: ${response.body}");
      print(
        "Edit Contract Request Payload: ${json.encode({"contractId": contractId, "contractNo": contractNo, "contractDate": contractDate, "comId": comId, "address": address, "purchaseDate": purchaseDate, "cp1": cp1, "cn": cn, "amcType": amcType, "paymentTerms": paymentTerms, "priceTermsAndCondID": priceTermsAndCondID, "gst": gst, "totalAmount": totalAmount, "remarks": remarks, "cgstamt": cgstamt, "sgstamt": sgstamt, "igstamt": igstamt, "total": total, "crby": crby, "status": status})}",
      );
      print(
        "Edit Contract Request Payload cPriceTermsAndCondChilds: ${json.encode({"cPriceTermsAndCondChilds": cPriceTermsAndCondChilds})}",
      );
      print(
        "Edit Contract Request Payload contractRegistrationChilds : ${json.encode({"contractRegistrationChilds": contractRegistrationChilds})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddContractModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddContractModel.fromJson(body);
      } else {
        throw Exception('Add Contract Failed');
      }
    }
  }

  Future<GetContractByIDModel> viewContractByIDResponse(
    String ContractId,
  ) async {
    var QueryParams = {
      "ContractId": ContractId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetContractByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetContractByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewContractByIDResponse: ${response.body}");
      print("viewContractByIDResponse: ${Url}");
      print("viewContractByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetContractByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetContractByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewContractByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddRecontractModel> addReContractResponse(
    String contractId,
    String contractNo,
    String contractDate,
    String comId,
    String address,
    String purchaseDate,
    String cp1,
    String cn,
    String amcType,
    String paymentTerms,
    String priceTermsAndCondID,
    String gst,
    String totalAmount,
    String remarks,
    String cgstamt,
    String sgstamt,
    String igstamt,
    String total,
    String crby,
    String status,
    List<Map<String, dynamic>> contractRegistrationChilds,
    List<Map<String, dynamic>> cPriceTermsAndCondChilds,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddReContract),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "contractId": contractId,
            "contractNo": contractNo,
            "contractDate": contractDate,
            "comId": comId,
            "address": address,
            "purchaseDate": purchaseDate,
            "cp1": cp1,
            "cn": cn,
            "amcType": amcType,
            "paymentTerms": paymentTerms,
            "priceTermsAndCondID": priceTermsAndCondID,
            "gst": gst,
            "totalAmount": totalAmount,
            "remarks": remarks,
            "cgstamt": cgstamt,
            "sgstamt": sgstamt,
            "igstamt": igstamt,
            "total": total,
            "crby": crby,
            "status": status,
            "reContractRegistrationChilds": contractRegistrationChilds,
            "reCPriceTermsAndCondChilds": cPriceTermsAndCondChilds,
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Add Re Contract Response: ${response.body}");
      print(
        "Add Re Contract Request Payload: ${json.encode({"contractId": contractId, "contractNo": contractNo, "contractDate": contractDate, "comId": comId, "address": address, "purchaseDate": purchaseDate, "cp1": cp1, "cn": cn, "amcType": amcType, "paymentTerms": paymentTerms, "priceTermsAndCondID": priceTermsAndCondID, "gst": gst, "totalAmount": totalAmount, "remarks": remarks, "cgstamt": cgstamt, "sgstamt": sgstamt, "igstamt": igstamt, "total": total, "crby": crby, "status": status})}",
      );
      print(
        "Add Re Contract Request Payload cPriceTermsAndCondChilds: ${json.encode({"reCPriceTermsAndCondChilds": cPriceTermsAndCondChilds})}",
      );
      print(
        "Add Re Contract Request Payload contractRegistrationChilds : ${json.encode({"reContractRegistrationChilds": contractRegistrationChilds})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddRecontractModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddRecontractModel.fromJson(body);
      } else {
        throw Exception('Add Re Contract Failed');
      }
    }
  }

  Future<AddRecontractModel> editReContractResponse(
    String contractId,
    String contractNo,
    String contractDate,
    String comId,
    String address,
    String purchaseDate,
    String cp1,
    String cn,
    String amcType,
    String paymentTerms,
    String priceTermsAndCondID,
    String gst,
    String totalAmount,
    String remarks,
    String cgstamt,
    String sgstamt,
    String igstamt,
    String total,
    String crby,
    String status,
    List<Map<String, dynamic>> contractRegistrationChilds,
    List<Map<String, dynamic>> cPriceTermsAndCondChilds,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateReContract),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "contractId": contractId,
            "reContractNo": contractNo,
            "contractDate": contractDate,
            "comId": comId,
            "address": address,
            "purchaseDate": purchaseDate,
            "cp1": cp1,
            "cn": cn,
            "amcType": amcType,
            "paymentTerms": paymentTerms,
            "priceTermsAndCondID": priceTermsAndCondID,
            "gst": gst,
            "totalAmount": totalAmount,
            "remarks": remarks,
            "cgstamt": cgstamt,
            "sgstamt": sgstamt,
            "igstamt": igstamt,
            "total": total,
            "crby": crby,
            "status": status,
            "reContractRegistrationChilds": contractRegistrationChilds,
            "reCPriceTermsAndCondChilds": cPriceTermsAndCondChilds,
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Edit Re Contract Response: ${response.body}");
      print(
        "Edit Re Contract Request Payload: ${json.encode({"contractId": contractId, "reContractNo": contractNo, "contractDate": contractDate, "comId": comId, "address": address, "purchaseDate": purchaseDate, "cp1": cp1, "cn": cn, "amcType": amcType, "paymentTerms": paymentTerms, "priceTermsAndCondID": priceTermsAndCondID, "gst": gst, "totalAmount": totalAmount, "remarks": remarks, "cgstamt": cgstamt, "sgstamt": sgstamt, "igstamt": igstamt, "total": total, "crby": crby, "status": status})}",
      );
      print(
        "Edit Re Contract Request Payload cPriceTermsAndCondChilds: ${json.encode({"reCPriceTermsAndCondChilds": cPriceTermsAndCondChilds})}",
      );
      print(
        "Edit Re Contract Request Payload contractRegistrationChilds : ${json.encode({"reContractRegistrationChilds": contractRegistrationChilds})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddRecontractModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddRecontractModel.fromJson(body);
      } else {
        throw Exception('Edit Re Contract Failed');
      }
    }
  }

  Future<GetReContractByIDModel> viewReContractByIDResponse(
    String ContractId,
  ) async {
    var QueryParams = {
      "ContractId": ContractId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetReContractByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetReContractByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewReContractByIDResponse: ${response.body}");
      print("viewReContractByIDResponse: ${Url}");
      print("viewReContractByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetReContractByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetReContractByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewReContractByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddSerialNosModel> addLicenceResponse(
    String contractPrefixChildId,
    int contractId,
    int contractChildId,
    int itemID,
    String machineSrNo,
    String startDate,
    String endDate,
    String crBy,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddSerialNos),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "contractPrefixChildId": contractPrefixChildId,
            "contractId": contractId,
            "contractChildId": contractChildId,
            "itemID": itemID,
            "machineSrNo": machineSrNo,
            "startDate": startDate,
            "endDate": endDate,
            "crBy": crBy,
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("addLicenceResponse: ${response.body}");
      print(
        "addLicence Request Payload: ${json.encode({"contractPrefixChildId": contractPrefixChildId, "contractId": contractId, "contractChildId": contractChildId, "itemID": itemID, "machineSrNo": machineSrNo, "startDate": startDate, "endDate": endDate, "crBy": crBy})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddSerialNosModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddSerialNosModel.fromJson(body);
      } else {
        throw Exception('addLicence Failed');
      }
    }
  }

  Future<GetSerialNosModel> viewLicenceNoResponse(
    String ContractChildId,
  ) async {
    var QueryParams = {
      "ContractChildId": ContractChildId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetSerialNos,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetSerialNos,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewLicenceNoResponse: ${response.body}");
      print("viewLicenceNoResponse: ${Url}");
      print("viewLicenceNoResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSerialNosModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSerialNosModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewLicenceNo List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllContractRegistrationModel> getContractRegistrationResponse(
    String SearchKeyword,
    String TodayContract,
  ) async {
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      if (GetStorage().read("todayContract") == true)
        "TodayContract": todayDate,
      "Start": "0",
      "Length": "100000",
      // "UserId": GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetAllContractRegistration,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllContractRegistration,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getContractRegistrationResponse: ${response.body}");
      print("getContractRegistrationResponse: ${Url}");
      print("getContractRegistrationResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllContractRegistrationModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllContractRegistrationModel.fromJson(body);
          return user;
        } else {
          throw Exception('getContract List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteContractModel> deleteContractResponse(String contractId) async {
    var response = await http
        .post(
          Uri.parse(Constant.DeleteContract),
          body: json.encode({"contractId": contractId}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteContractResponse: ${response.body}");
      print(
        "deleteContractResponse: ${json.encode({"contractId": contractId})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteContractModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteContractModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteContract Fail ');
      }
    }
  }

  Future<GetTermsAndCondByIDModel> viewTermsAndCondByIDResponse(
    String Id,
  ) async {
    var QueryParams = {
      "Id": Id,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetTermsAndCondByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetTermsAndCondByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewTermsAndCondByIDResponse: ${response.body}");
      print("viewTermsAndCondByIDResponse: ${Url}");
      print("viewTermsAndCondByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetTermsAndCondByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetTermsAndCondByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewTermsAndCondByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllTermsAndCondModel> getTermsAndCondResponse(
    String SearchKeyword,
  ) async {
    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(
      Constant.GetAllTermsAndCond,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllTermsAndCond,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getTermsAndCondResponse: ${response.body}");
      print("getTermsAndCondResponse: ${Url}");
      print("getTermsAndCondResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllTermsAndCondModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllTermsAndCondModel.fromJson(body);
          return user;
        } else {
          throw Exception('getTermsAndCond List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<WorkingStatusModel> workingStatusResponse(String complainId) async {
    var response = await http
        .post(
          Uri.parse(Constant.WorkingStatus),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "complainId": complainId,
            "Lat": GetStorage().read('lat').toString(),
            "Long": GetStorage().read('long').toString(),
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("workingStatusResponse Response: ${response.body}");
      print(
        "workingStatusResponse Request Payload: ${json.encode({"complainId": complainId, "Lat": GetStorage().read('lat').toString(), "Long": GetStorage().read('long').toString()})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return WorkingStatusModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return WorkingStatusModel.fromJson(body);
      } else {
        throw Exception('workingStatusResponse Failed');
      }
    }
  }

  Future<AddSolveComplainImageModel> addSolveImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
      var Url = Uri.parse("${Constant.ComplainimgUpload}/${id}");
      var response = await http.post(
        Uri.parse("${Constant.ComplainimgUpload}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddSolveComplainImageModel.fromJson(body);
        print("addSolveImageResponse response + ${body}");
        print("addSolveImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddSolveComplainImageModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<AddSolveComplainSignModel> addSolveSignImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
      var Url = Uri.parse("${Constant.ComplainSignatureUpload}/${id}");
      var response = await http.post(
        Uri.parse("${Constant.ComplainSignatureUpload}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = AddSolveComplainSignModel.fromJson(body);
        print("addSolveSignImageResponse response + ${body}");
        print("addSolveSignImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddSolveComplainSignModel.fromJson(body);
          return user;
        } else {
          throw Exception('Image fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<Uint8List> fetchContractReturnPdf(String id) async {
    final response = await http
        .get(
          Uri.parse(
            "${Constant.API_PDF_URL}/ContractRegistrationMasters/Print3/$id?LetterHeadYN=0&PrintAddOnsYN=0&PrintAddlFeaturesYN=0&PrintStdAccessoriesYN=0&PrintTaxDetailsYN=0",
          ),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      print("Done generating PDF data");
      print("fetchContractReturnPdf Response body: ${response.body}");
      print("fetchContractReturnPdf Response headers: ${response.headers}");
      print(
        "fetchContractReturnPdf Response API_PDF_URL: ${Constant.API_PDF_URL}/ContractRegistrationMasters/Print3/$id?LetterHeadYN=0&PrintAddOnsYN=0&PrintAddlFeaturesYN=0&PrintStdAccessoriesYN=0&PrintTaxDetailsYN=0",
      );

      return response.bodyBytes;
    } else {
      throw Exception(
        "Failed to load fetchContract document PDF: ${response.statusCode}",
      );
    }
  }

  Future<ComplainNumberModel> getComplainNoResponse() async {
    try {
      var response = await http.get(
        Uri.parse(Constant.GetComplainNo),
        // body: json.encode({"UserId": GetStorage().read("UserID")}),
        headers: {"Content-Type": "application/json"},
      );
      print("response :$response");
      if (kDebugMode) {
        print("getComplainNoResponse UserId: ${GetStorage().read("UserID")}");
        print(
          "getComplainNoResponse request_params: ${json.encode({"UserId": GetStorage().read("UserID")})}",
        );
        print("getComplainNoResponse Status Code: ${response.statusCode}");
        print("getComplainNoResponse  Body: ${response}");
        print("getComplainNoResponse  Body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = ComplainNumberModel.fromJson(body);
        return user;
      } else {
        if (body["Error"] != null && body["Error"].isNotEmpty) {
          var user = ComplainNumberModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      print("getLeadNoResponse error: $e");
    }
    throw Exception("Error fetching getLeadNoResponse");
  }

  Future<GetServiceNoModel> getServiceNoResponse() async {
    try {
      var response = await http.get(
        Uri.parse(Constant.GetServiceNo),
        // body: json.encode({"UserId": GetStorage().read("UserID")}),
        headers: {"Content-Type": "application/json"},
      );
      print("response :$response");
      if (kDebugMode) {
        print("getServiceNoResponse UserId: ${GetStorage().read("UserID")}");
        print(
          "getServiceNoResponse request_params: ${json.encode({"UserId": GetStorage().read("UserID")})}",
        );
        print("getServiceNoResponse Status Code: ${response.statusCode}");
        print("getServiceNoResponse  Body: ${response}");
        print("getServiceNoResponse  Body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetServiceNoModel.fromJson(body);
        return user;
      } else {
        if (body["Error"] != null && body["Error"].isNotEmpty) {
          var user = GetServiceNoModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      print("getServiceNoResponse error: $e");
    }
    throw Exception("Error fetching getServiceNoResponse");
  }


  Future<AddServiceModel> addServiceResponse(
    String serviceId,
    String serviceNo,
    String serviceDate,
    int comId,
    int dealerComId,
    String address,
    String pincode,
    String mobileNo,
    String serviceCustomerName,
    String serialNo,
    String salesDate,
    int itemID,
    int brandId,
    int cityId,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddService),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "serviceId": serviceId,
            "serviceNo": serviceNo,
            "serviceDate": serviceDate,
            "comId": comId,
            "dealerComId": dealerComId,
            "address": address,
            "pincode": pincode,
            "mobileNo": mobileNo,
            "serviceCustomerName": serviceCustomerName,
            "serialNo": serialNo,
            "salesDate": salesDate,
            "itemID": itemID,
            "brandId": brandId,
            "cityId": cityId,
            "userId": GetStorage().read("UserID"),
            "crby": GetStorage().read("name"),
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Add Service Response: ${response.body}");
      print(
        "Add Service Request Payload: ${json.encode({"serviceId": serviceId, "serviceNo": serviceNo, "serviceDate": serviceDate, "comId": comId, "dealerComId": dealerComId, "address": address, "pincode": pincode, "mobileNo": mobileNo, "serviceCustomerName": serviceCustomerName, "serialNo": serialNo, "salesDate": salesDate, "itemID": itemID, "brandId": brandId,"cityId":cityId, "userId": GetStorage().read("UserID"), "crby": GetStorage().read("name")})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddServiceModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddServiceModel.fromJson(body);
      } else {
        throw Exception('Add Service Failed');
      }
    }
  }

  Future<AddServiceModel> editServiceResponse(
    String serviceId,
    String serviceNo,
    String serviceDate,
    int comId,
    int dealerComId,
    String address,
    String pincode,
    String mobileNo,
    String serviceCustomerName,
    String serialNo,
    String salesDate,
    int itemID,
    int brandId,
    int cityId,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateService),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "serviceId": serviceId,
            "serviceNo": serviceNo,
            "serviceDate": serviceDate,
            "comId": comId,
            "dealerComId": dealerComId,
            "address": address,
            "pincode": pincode,
            "mobileNo": mobileNo,
            "serviceCustomerName": serviceCustomerName,
            "serialNo": serialNo,
            "salesDate": salesDate,
            "itemID": itemID,
            "brandId": brandId,
            "cityId": cityId,
            "userId": GetStorage().read("UserID"),
            "crby": GetStorage().read("name"),
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("Edit Service Response: ${response.body}");
      print(
        "Edit Service Request Payload: ${json.encode({"serviceId": serviceId, "serviceNo": serviceNo, "serviceDate": serviceDate, "comId": comId, "dealerComId": dealerComId, "address": address, "pincode": pincode, "mobileNo": mobileNo, "serviceCustomerName": serviceCustomerName, "serialNo": serialNo, "salesDate": salesDate, "itemID": itemID, "brandId": brandId, "cityId": cityId, "userId": GetStorage().read("UserID"), "crby": GetStorage().read("name")})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return AddServiceModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return AddServiceModel.fromJson(body);
      } else {
        throw Exception('Add Contract Failed');
      }
    }
  }

  Future<GetServiceByIDModel> viewServiceByIDResponse(String ServiceId) async {
    var QueryParams = {
      "ServiceId": ServiceId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetServiceByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetServiceByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewServiceByIDResponse: ${response.body}");
      print("viewServiceByIDResponse: ${Url}");
      print("viewServiceByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetServiceByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetServiceByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewServiceByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetAllServiceRegistrationModel> getServiceRegistrationResponse(
    String SearchKeyword,
    // String TodayService,
    // String OverdueService,
    // String TodaySolveService,
    // String Status,
  ) async {
    // var QueryParams = {
    //   "SearchKeyword": SearchKeyword,
    //   "Start": "0",
    //   "Length": "100000",
    //   "UserId": GetStorage().read('UserID'),
    // };
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      // if (GetStorage().read("todayService") == true) "TodayService": todayDate,
      //
      // if (GetStorage().read("overDueDate") == true)
      //   "OverdueService": todayDate,
      //
      // if (GetStorage().read("todaySolve") == true)
      //   "TodaySolveService": todayDate,
      "Start": "0",
      "Length": "100000",
      "UserID": GetStorage().read('UserID'),
      //  "Status": Status,
    };
    var Url = Uri.parse(
      Constant.GetAllServiceRegistration,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllServiceRegistration,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getServiceRegistrationResponse: ${response.body}");
      print("getServiceRegistrationResponse: ${Url}");
      print("getServiceRegistrationResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllServiceRegistrationModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllServiceRegistrationModel.fromJson(body);
          return user;
        } else {
          throw Exception('getServiceRegistration List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<DeleteServiceModel> deleteServiceResponse(String serviceId) async {
    var response = await http
        .post(
          Uri.parse(Constant.DeleteService),
          body: json.encode({"serviceId": serviceId}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteContractResponse: ${response.body}");
      print("deleteContractResponse: ${json.encode({"serviceId": serviceId})}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteServiceModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteServiceModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteContract Fail ');
      }
    }
  }

  Future<GetAllServiceTypeModel> getServiceTypeResponse(
    // String SearchKeyword,
  ) async {
    var QueryParams = {
      // "SearchKeyword": SearchKeyword,
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(
      Constant.GetAllServiceType,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetAllServiceType,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getServiceTypeResponse: ${response.body}");
      print("getServiceTypeResponse: ${Url}");
      print("getServiceTypeResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllServiceTypeModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetAllServiceTypeModel.fromJson(body);
          return user;
        } else {
          throw Exception('getServiceType List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  // Future<WorkingStatusModel> workingStatusResponse(String complainId) async {
  //   var response = await http
  //       .post(
  //     Uri.parse(Constant.WorkingStatus),
  //     headers: {'Content-Type': 'application/json'},
  //     body: json.encode({
  //       "complainId": complainId,
  //       "Lat": GetStorage().read('lat').toString(),
  //       "Long": GetStorage().read('long').toString(),
  //     }),
  //   )
  //       .timeout(Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("workingStatusResponse Response: ${response.body}");
  //     print(
  //       "workingStatusResponse Request Payload: ${json.encode({
  //         "complainId": complainId,
  //         "Lat": GetStorage().read('lat').toString(),
  //         "Long": GetStorage().read('long').toString()
  //       })}",
  //     );
  //   }
  //
  //   final body = json.decode(response.body);
  //
  //   if (response.statusCode == 200) {
  //     return WorkingStatusModel.fromJson(body);
  //   } else {
  //     if (body['error'] != null && body['error'].isNotEmpty) {
  //       return WorkingStatusModel.fromJson(body);
  //     } else {
  //       throw Exception('workingStatusResponse Failed');
  //     }
  //   }
  // }

  Future<ServiceimgUploadModel> addServiceImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
      var Url = Uri.parse("${Constant.ServiceimgUpload}/${id}");
      var response = await http.post(
        Uri.parse("${Constant.ServiceimgUpload}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = ServiceimgUploadModel.fromJson(body);
        print("addServiceImageResponse response + ${body}");
        print("addServiceImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ServiceimgUploadModel.fromJson(body);
          return user;
        } else {
          throw Exception('addServiceImage fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ServiceSignatureUploadModel> addServiceSignImageResponse(
    File? data,
    String? id,
  ) async {
    Uint8List? binaryImage = await data!.readAsBytes();

    try {
      var headers = {
        'Content-Type': 'image/jpg',
        'Accept': '*/*',
        'Content-Length': binaryImage.length.toString(),
        'Connection': 'keep-alive',
      };
      var Url = Uri.parse("${Constant.ServiceSignatureUpload}/${id}");
      var response = await http.post(
        Uri.parse("${Constant.ServiceSignatureUpload}/${id}"),
        headers: headers,
        body: binaryImage,
      );

      print("data path + ${path.basename(data.path)}");

      final Map<String, dynamic> body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = ServiceSignatureUploadModel.fromJson(body);
        print("addServiceSignImageResponse response + ${body}");
        print("addServiceSignImageResponse Url+ ${Url}");
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = ServiceSignatureUploadModel.fromJson(body);
          return user;
        } else {
          throw Exception('addServiceSignImage fail');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetServiceSolveByIDModel> viewServiceSolveByIDResponse(
    String ServiceId,
  ) async {
    var QueryParams = {
      "ServiceId": ServiceId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetServiceSolveByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetServiceSolveByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewServiceSolveByIDResponse: ${response.body}");
      print("viewServiceSolveByIDResponse: ${Url}");
      print("viewServiceSolveByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetServiceSolveByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetServiceSolveByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewServiceSolveByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<GetServiceAssignByIDModel> viewServiceAssignByIDResponse(String ServiceId,) async {
    var QueryParams = {
      "ServiceId": ServiceId,
      // "Start": "0",
      // "Length": "100000",
      // "UserId":GetStorage().read('UserID'),
    };
    var Url = Uri.parse(
      Constant.GetServiceAssignByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetServiceAssignByID,
          ).replace(queryParameters: QueryParams),
          // body: json.encode({"StateID": StateID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewServiceAssignByIDResponse: ${response.body}");
      print("viewServiceAssignByIDResponse: ${Url}");
      print("viewServiceAssignByIDResponse QueryParams: ${QueryParams}");
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetServiceAssignByIDModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetServiceAssignByIDModel.fromJson(body);
          return user;
        } else {
          throw Exception('viewServiceAssignByID List  Fail ');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }



  Future<AddServiceAssignModel> addServiceAssignResponse(
    String serviceId,
    String assignUserId,
    String assigneDate,
    String assigneRemarks,
    String packageId,
    String packageCharges,
    String userName,
    String person,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddServiceAssign),
          body: json.encode({
            "serviceId": serviceId,
            "assignUserId": assignUserId,
            "assigneDate": assigneDate,
            "assigneRemarks": assigneRemarks,
            "packageId": packageId,
            "packageCharges": packageCharges,
            "userName": userName,
            "person": person,
            // "Lat": GetStorage().read('lat'),
            // "Long": GetStorage().read('long'),
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("addAssignResponse: ${response.body}");
      print(
        "addAssignResponse req_Response: ${json.encode({
          "serviceId": serviceId,
          "assignUserId": assignUserId,
          "assigneDate": assigneDate,
          "assigneRemarks": assigneRemarks,
          "packageId": packageId,
          "packageCharges": packageCharges,
          "userName": userName,
          "person": person,
          // "Lat": GetStorage().read('lat'),
          // "Long": GetStorage().read('long'),
        })}",
      );
    }
    try {
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = AddServiceAssignModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = AddServiceAssignModel.fromJson(body);
          return user;
        } else {
          throw Exception('add AssignResponse failed');
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<ServiceSolveModel> addServiceSolveResponse(
    String serviceId,
    String userId,
    String solveDate,
    String remarks,
    String total,
    String doneLift,
    String remainingLift,
    // String serviceCharges,
    // String generalDiscount,
    // String roundOf,
    // String roundOfAmt,
    // String grandTotal,
    String receivedAmt,
    String remainingAmt,
    List<Map<String, dynamic>> serviceAssignDetailsJson,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.ServiceSolve),
          body: json.encode({
            "serviceId": serviceId,
            "userId": userId,
            "solveDate": solveDate,
            "remarks": remarks,
            "total": total,
            "doneLift": doneLift,
            "remainingLift": remainingLift,
            // "serviceCharges": serviceCharges,
            // "generalDiscount": generalDiscount,
            // "roundOf": roundOf,
            // "roundOfAmt": roundOf,
            // "grandTotal": grandTotal,
            "receivedAmt": receivedAmt,
            "remainingAmt": remainingAmt,
            "Lat": GetStorage().read('lat').toString(),
            "Long": GetStorage().read('long').toString(),
            "serviceAssignDetailsJson": serviceAssignDetailsJson,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("add Service Solve Response: ${response.body}");
      print(
        "add Service Solve Response: ${json.encode({
          "serviceId": serviceId,
          "userId": userId,
          "solveDate": solveDate,
          "remarks": remarks,
          "total": total,
          "doneLift": doneLift,
          "remainingLift": remainingLift,
          // "serviceCharges": serviceCharges,
          // "generalDiscount": generalDiscount,
          // "roundOf": roundOf,
          // "roundOfAmt": roundOf,
          // "grandTotal": grandTotal,
          "receivedAmt": receivedAmt,
          "remainingAmt": remainingAmt,
          "Lat": GetStorage().read('lat').toString(),
          "Long": GetStorage().read('long').toString(),
          "serviceAssignDetailsJson": serviceAssignDetailsJson,
        })}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = ServiceSolveModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = ServiceSolveModel.fromJson(body);

        return user;
      } else {
        throw Exception('add Service Solve  Fail ');
      }
    }
  }

  Future<ServiceWorkingStatusModel> serviceWorkingStatusResponse(
    String serviceId,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.ServiceWorkingStatus),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            "serviceId": serviceId,
            "Lat": GetStorage().read('lat').toString(),
            "Long": GetStorage().read('long').toString(),
          }),
        )
        .timeout(Duration(seconds: 10000));

    if (kDebugMode) {
      print("serviceWorkingStatusResponse Response: ${response.body}");
      print(
        "serviceWorkingStatusResponse Request Payload: ${json.encode({"serviceId": serviceId, "Lat": GetStorage().read('lat').toString(), "Long": GetStorage().read('long').toString()})}",
      );
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return ServiceWorkingStatusModel.fromJson(body);
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        return ServiceWorkingStatusModel.fromJson(body);
      } else {
        throw Exception('serviceWorkingStatusResponse Failed');
      }
    }
  }

  Future<GetServiceUserLocationModel> googleServiceUserLocationResponse(
    String EmployeeID,
  ) async {
    try {
      // Determine the UserID to send based on UserType
      String userID;
      if (GetStorage().read("UserType") == "1") {
        userID = EmployeeID; // Use provided EmployeeID for UserType 2
      } else {
        userID = GetStorage().read('UserID'); // Default to stored UserID
      }

      // If UserType is 2 and EmployeeID is empty or null, fetch all users
      // Assuming API handles empty UserID to return all users' locations
      var Url = Uri.parse(Constant.GetServiceUserLocation);
      var QueryParams = {
        "UserID": userID.isEmpty
            ? ""
            : userID, // Send empty string for all users
      };

      var response = await http
          .get(
            Uri.parse(
              Constant.GetServiceUserLocation,
            ).replace(queryParameters: QueryParams),
            // body: requestBody,
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(
            const Duration(seconds: 10),
          ); // Reduced timeout for practicality

      if (kDebugMode) {
        print("googleServiceUserLocationResponse request_params --> $Url");
        print("googleServiceUserLocationResponse: ${response.body}");
      }

      final body = json.decode(response.body);

      if (response.statusCode == 200) {
        var user = GetServiceUserLocationModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetServiceUserLocationModel.fromJson(body);
          return user;
        } else {
          throw Exception(
            'googleServiceUserLocationResponse Failed: ${response.statusCode}',
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("googleServiceUserLocationResponse Error: $e");
      }
      throw Exception('googleServiceUserLocationResponse Failed: $e');
    }
  }

  Future<Uint8List> fetchServiceReturnPdf(String id) async {
    final response = await http
        .get(
          Uri.parse(
            "${Constant.API_PDF_URL}/ServiceRegistrationMasters/GenerateReport/$id",
            // "LetterHeadYN=0&PrintAddOnsYN=0&PrintAddlFeaturesYN=0&PrintStdAccessoriesYN=0&PrintTaxDetailsYN=0",
          ),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      print("Done generating PDF data");
      print("fetchServiceReturnPdf Response body: ${response.body}");
      print("fetchServiceReturnPdf Response headers: ${response.headers}");
      print(
        "fetchServiceReturnPdf Response API_PDF_URL: ${Constant.API_PDF_URL}/ServiceRegistrationMasters/GenerateReport/$id",
        // "?LetterHeadYN=0&PrintAddOnsYN=0&PrintAddlFeaturesYN=0&PrintStdAccessoriesYN=0&PrintTaxDetailsYN=0",
      );

      return response.bodyBytes;
    } else {
      throw Exception(
        "Failed to load fetchService document PDF: ${response.statusCode}",
      );
    }
  }

  Future<GetAllLeadModel> getAllLeadResponse(
    String SearchKeyword,
    String LeadTodayDate,
    String OverDueDate,
    String FollowupDate,
  ) async {
    // Format today's date
    String todayDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    print("Formatted Today Date = $todayDate");

    var QueryParams = {
      "SearchKeyword": SearchKeyword,
      "Start": "0",
      "Length": "100000",

      if (GetStorage().read("date") == true) "LeadTodayDate": todayDate,

      if (GetStorage().read("follow_today") == true) "FollowupDate": todayDate,

      if (GetStorage().read("overDueDate") == true) "OverDueDate": todayDate,
    };

    var url = Uri.parse(
      Constant.GetAllLead,
    ).replace(queryParameters: QueryParams);

    var response = await http
        .get(url, headers: {'Content-Type': 'application/json'})
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("getAllLeadResponse URL: $url");
      print("QueryParams ===>: $QueryParams");
    }

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return GetAllLeadModel.fromJson(body);
    } else {
      throw Exception('getAllLead Fail');
    }
  }

  // Future<GetAllLeadModel> getAllLeadResponse(
  //     String SearchKeyword,
  //     String LeadTodayDate,
  //     String OverDueDate,
  //     String FollowupDate,
  //     String TreatmentTodayDate,
  //
  //     ) async {
  //   Date = DateTime.now();
  //   DateController.text = DateFormat('dd-MM-yyyy').format(Date!);
  //   DateTime date =
  //   DateFormat('dd-MM-yyyy').parse(DateController.text.toString());
  //
  //   print("date + ${DateController.text}");
  //   var QueryParams = {
  //     "SearchKeyword": SearchKeyword,
  //     // "Status": "1",
  //     "Start": "0",
  //     "Length": "100000",
  //     if (GetStorage().read("date") == true) 'LeadTodayDate': LeadTodayDate,
  //     if (GetStorage().read("follow_today") == true)"FollowupDate": "${DateController.text.toString()}",
  //     if (GetStorage().read("overDueDate") == true)"OverDueDate": "${DateController.text.toString()}",
  //     if (GetStorage().read("treatmentTodayDate") == true)"TreatmentTodayDate": "${DateController.text.toString()}",
  //   };
  //
  //   var url = Uri.parse(Constant.GetAllLead)
  //       .replace(queryParameters: QueryParams);
  //
  //   var response = await http.get(url, headers: {
  //     'Content-Type': 'application/json'
  //   }).timeout(const Duration(seconds: 10000));
  //
  //   if (kDebugMode) {
  //     print("getAllLeadResponse URL: $url");
  //     print("getAllLeadResponse BODY: ${response.body}");
  //     print("getAllLeadResponse QueryParams: ${QueryParams}");
  //   }
  //
  //   final body = json.decode(response.body);
  //
  //   if (response.statusCode == 200) {
  //     return GetAllLeadModel.fromJson(body);
  //   } else {
  //     throw Exception('getAllLead Fail');
  //   }
  // }
  Future<AddLeadModel> addLeadResponse(
    String LeadID,
    String LeadNo,
    String LeadDate,
    String PatientName,
    String MobileNo,
    String AltMobileNo,
    String Email,
    String CityID,
    String StateID,
    String RefName,
    String RefNo,
    String Status,
    String City,
    String DateofBirth,
    String CentreName,
    String CreatedBy,
    List<Map<String, dynamic>> LeadChilds,
    //String OrderDetailsJson,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddLead),
          body: json.encode({
            "LeadID": LeadID,
            "LeadNo": LeadNo,
            "LeadDate": LeadDate,
            "PatientName": PatientName,
            "MobileNo": MobileNo,
            "AltMobileNo": AltMobileNo,
            "Email": Email,
            "CityID": CityID == "" ? null : CityID,
            "StateID": StateID == "" ? null : StateID,
            "RefName": RefName,
            "RefNo": RefNo,
            "Status": Status,
            "City": City,
            "DateofBirth": DateofBirth,
            "CentreName": CentreName,
            "CreatedBy": CreatedBy,
            "LeadChilds": LeadChilds,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print(
        "addLeadResponse: ${json.encode({"LeadID": LeadID, "LeadNo": LeadNo, "LeadDate": LeadDate, "PatientName": PatientName, "MobileNo": MobileNo, "AltMobileNo": AltMobileNo, "Email": Email, "CityID": CityID == "" ? null : CityID, "StateID": StateID == "" ? null : StateID, "RefName": RefName, "RefNo": RefNo, "Status": Status, "City": City, "DateofBirth": DateofBirth, "CentreName": CentreName, "CreatedBy": CreatedBy, "LeadChilds": LeadChilds})}",
      );
      print("response : ${response.body}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('addLeadResponse Fail ');
      }
    }
  }

  Future<AddLeadModel> editLeadResponse(
    String LeadID,
    String LeadNo,
    String LeadDate,
    String PatientName,
    String MobileNo,
    String AltMobileNo,
    String Email,
    String CityID,
    String StateID,
    String RefName,
    String RefNo,
    String Status,
    String City,
    String DateofBirth,
    String CentreName,
    String CreatedBy,
    List<Map<String, dynamic>> LeadChilds,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateLead),
          body: json.encode({
            "LeadID": LeadID,
            "LeadNo": LeadNo,
            "LeadDate": LeadDate,
            "PatientName": PatientName,
            "MobileNo": MobileNo,
            "AltMobileNo": AltMobileNo,
            "Email": Email,
            "CityID": (CityID.isEmpty || CityID == "null") ? null : CityID,
            "StateID": (StateID.isEmpty || StateID == "null") ? null : StateID,
            //  "CityID":CityID == "" ? null : CityID,
            //    "StateID":StateID == "" ? null : StateID,
            "RefName": RefName,
            "RefNo": RefNo,
            "Status": Status,
            "City": City,
            "DateofBirth": DateofBirth,
            "CentreName": CentreName,
            "CreatedBy": CreatedBy,
            "LeadChilds": LeadChilds,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print(
        "editLeadResponse: ${json.encode({
          "LeadID": LeadID,
          "LeadNo": LeadNo,
          "LeadDate": LeadDate,
          "PatientName": PatientName,
          "MobileNo": MobileNo,
          "AltMobileNo": AltMobileNo,
          "Email": Email,
          "CityID": (CityID.isEmpty || CityID == "null") ? null : CityID,
          "StateID": (StateID.isEmpty || StateID == "null") ? null : StateID,

          // "CityID":CityID == "" ? null : CityID,
          // "StateID":StateID == "" ? null : StateID,
          "RefName": RefName,
          "RefNo": RefNo,
          "Status": Status,
          "City": City,
          "DateofBirth": DateofBirth,
          "CentreName": CentreName,
          "CreatedBy": CreatedBy,
          "LeadChilds": LeadChilds,
        })}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('editLeadResponse Fail ');
      }
    }
  }

  Future<DeleteLeadModel> deleteLeadResponse(String leadID) async {
    var response = await http
        .post(
          Uri.parse(Constant.DeleteLead),
          body: json.encode({"leadID": leadID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteLeadResponse: ${response.body}");
      print("deleteLeadResponse: ${json.encode({"leadID": leadID})}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteLeadModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteLeadModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteLeadResponse Fail ');
      }
    }
  }

  Future<GetLeadByIDModel> viewLeadResponse(String LeadID) async {
    var QueryParams = {"LeadID": LeadID};
    var url = Uri.parse(
      Constant.GetLeadByID,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(Constant.GetLeadByID).replace(queryParameters: QueryParams),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewLeadResponse: ${response.body}");
      print("viewLeadResponse: ${url}");
      print(
        "viewLeadResponse request_params -->${json.encode({"LeadID": LeadID})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetLeadByIDModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetLeadByIDModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewLead Fail ');
      }
    }
  }

  Future<AddLeadFollowUpModel> addLeadFollowUpResponse(
    String leadFollowUpID,
    String leadID,
    String leadNo,
    String patientName,
    String diseaseName,
    String followupDetails,
    String personName,
    String nextFollowupVisitDate,
    String crBy,
    String status,
    String followUpNo,
    String followupDate,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.AddLeadFollowUp),
          body: json.encode({
            "leadFollowUpID": leadFollowUpID,
            "leadID": leadID,
            "leadNo": leadNo,
            "patientName": patientName,
            "diseaseName": diseaseName,
            "followupDetails": followupDetails,
            "personName": personName,
            "nextFollowupVisitDate": nextFollowupVisitDate,
            "crBy": crBy,
            "status": status,
            "followUpNo": followUpNo,
            "followupDate": followupDate,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("add Lead FollowUp Response: ${response.body}");
      print(
        "add Lead FollowUp Response: ${json.encode({"leadFollowUpID": leadFollowUpID, "leadID": leadID, "leadNo": leadNo, "patientName": patientName, "diseaseName": diseaseName, "followupDetails": followupDetails, "personName": personName, "nextFollowupVisitDate": nextFollowupVisitDate, "crBy": crBy, "status": status, "followUpNo": followUpNo, "followupDate": followupDate})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = AddLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = AddLeadFollowUpModel.fromJson(body);

        return user;
      } else {
        throw Exception('add Lead FollowUp Fail ');
      }
    }
  }

  Future<UpdateLeadFollowUpModel> editLeadFollowUpResponse(
    String leadFollowUpID,
    String leadID,
    String leadNo,
    String patientName,
    String diseaseName,
    String followupDetails,
    String personName,
    String nextFollowupVisitDate,
    String crBy,
    String status,
    String followUpNo,
    String followupDate,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.UpdateLeadFollowUp),
          body: json.encode({
            "leadFollowUpID": leadFollowUpID,
            "leadID": leadID,
            "leadNo": leadNo,
            "patientName": patientName,
            "diseaseName": diseaseName,
            "followupDetails": followupDetails,
            "personName": personName,
            "nextFollowupVisitDate": nextFollowupVisitDate,
            "crBy": crBy,
            "status": status,
            "followUpNo": followUpNo,
            "followupDate": followupDate,
          }),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("edit Lead FollowUp Response: ${response.body}");
      print(
        "Edit Lead Follow List Response: ${json.encode({"leadFollowUpID": leadFollowUpID, "leadID": leadID, "leadNo": leadNo, "patientName": patientName, "diseaseName": diseaseName, "followupDetails": followupDetails, "personName": personName, "nextFollowupVisitDate": nextFollowupVisitDate, "crBy": crBy, "status": status, "followUpNo": followUpNo, "followupDate": followupDate})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = UpdateLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = UpdateLeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('Edit Lead Follow Fail');
      }
    }
  }

  Future<LeadFollowUpModel> leadFollowUpListResponse(
    String LeadID,
    String Status,
  ) async {
    var QueryParams = {
      "LeadID": LeadID,
      "Status": Status,
      "Start": "0",
      "Length": "100000",
    };
    var Url = Uri.parse(
      Constant.LeadFollowUp,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.LeadFollowUp,
          ).replace(queryParameters: QueryParams),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("leadFollowUpListResponse: ${response.body}");
      print("leadFollowUpListResponse QueryParams : ${QueryParams}");
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = LeadFollowUpModel.fromJson(body);
      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = LeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('FollowUp List  Fail ');
      }
    }
  }

  Future<DeleteLeadFollowUpModel> deleteFollowUpLeadResponse(
    String leadFollowUpID,
  ) async {
    var response = await http
        .post(
          Uri.parse(Constant.DeleteLeadFollowUp),
          body: json.encode({"leadFollowUpID": leadFollowUpID}),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("deleteLeadResponse: ${response.body}");
      print(
        "deleteLeadResponse: ${json.encode({"leadFollowUpID": leadFollowUpID})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = DeleteLeadFollowUpModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = DeleteLeadFollowUpModel.fromJson(body);
        return user;
      } else {
        throw Exception('deleteLeadResponse Fail ');
      }
    }
  }

  Future<GetLeadFollowUpByIdModel> viewFollowUpLeadResponse(
    String LeadFollowUpId,
  ) async {
    var QueryParams = {"LeadFollowUpId": LeadFollowUpId};
    var url = Uri.parse(
      Constant.GetLeadFollowUpById,
    ).replace(queryParameters: QueryParams);
    var response = await http
        .get(
          Uri.parse(
            Constant.GetLeadFollowUpById,
          ).replace(queryParameters: QueryParams),
          headers: {'Content-Type': 'application/json'},
        )
        .timeout(const Duration(seconds: 10000));

    if (kDebugMode) {
      print("viewFollowUpLeadResponse: ${response.body}");
      print("viewFollowUpLeadResponse: ${url}");
      print(
        "viewFollowUpLeadResponse request_params -->${json.encode({"LeadFollowUpId": LeadFollowUpId})}",
      );
    }
    final body = json.decode(response.body);
    if (response.statusCode == 200) {
      var user = GetLeadFollowUpByIdModel.fromJson(body);

      return user;
    } else {
      if (body['error'] != null && body['error'].isNotEmpty) {
        var user = GetLeadFollowUpByIdModel.fromJson(body);
        return user;
      } else {
        throw Exception('viewFollowUpLead Fail ');
      }
    }
  }

  Future<GetSalesDataBySerialNoModel> getSalesDataBySerialNoResponse(String? SerialNo,) async {
    try {
      var QueryParams = {"SerialNo": SerialNo};
      var Url = Uri.parse(
        Constant.GetSalesDataBySerialNo,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
            Uri.parse(
              Constant.GetSalesDataBySerialNo,
            ).replace(queryParameters: QueryParams),
            // body: json.encode({
            //   "UserID": GetStorage().read('UserID'),
            //   "FromDate": FromDate,
            //   "ToDate": ToDate,
            //   "CustomerID": CustomerID,
            // }),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getSalesDataBySerialNoResponse: ${response.body})}");
        print("getSalesDataBySerialNoResponse: ${Url})}");
        print(
          "getSalesDataBySerialNoResponse: ${json.encode({
            // "UserID": GetStorage().read('UserID'),
            // "FromDate": FromDate,
            // "ToDate": ToDate,
            "SerialNo": SerialNo,
          })}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetSalesDataBySerialNoModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetSalesDataBySerialNoModel.fromJson(body);
          return user;
        } else {
          throw Exception('getSalesDataBySerialNoResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getSalesDataBySerialNoResponse Data : $e');
    }
  }

  Future<GetServiceDataBySerialNoModel> getServiceDataBySerialNoResponse(String? SerialNo,) async {
    try {
      var QueryParams = {"SerialNo": SerialNo};
      var Url = Uri.parse(
        Constant.GetServiceDataBySerialNo,
      ).replace(queryParameters: QueryParams);
      var response = await http
          .get(
        Uri.parse(
          Constant.GetServiceDataBySerialNo,
        ).replace(queryParameters: QueryParams),
        // body: json.encode({
        //   "UserID": GetStorage().read('UserID'),
        //   "FromDate": FromDate,
        //   "ToDate": ToDate,
        //   "CustomerID": CustomerID,
        // }),
        headers: {'Content-Type': 'application/json'},
      )
          .timeout(const Duration(seconds: 10000));

      if (kDebugMode) {
        print("getServiceDataBySerialNoResponse: ${response.body})}");
        print("getServiceDataBySerialNoResponse: ${Url})}");
        print(
          "getServiceDataBySerialNoResponse: ${json.encode({
            // "UserID": GetStorage().read('UserID'),
            // "FromDate": FromDate,
            // "ToDate": ToDate,
            "SerialNo": SerialNo,
          })}",
        );
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetServiceDataBySerialNoModel.fromJson(body);
        return user;
      } else {
        if (body['error'] != null && body['error'].isNotEmpty) {
          var user = GetServiceDataBySerialNoModel.fromJson(body);
          return user;
        } else {
          throw Exception('getServiceDataBySerialNoResponse List  Fail ');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error: $e");
      }
      throw Exception('Failed to getServiceDataBySerialNoResponse Data : $e');
    }
  }


  Future<GetAllProblemModel> getProblemsResponse() async {
    try {

      var QueryParams = {"Start": "0" , "Length": "100000"};
      var response = await http.get(
        Uri.parse(Constant.GetAllProblem).replace(queryParameters: QueryParams),
        // body: json.encode({"UserId": GetStorage().read("UserID")}),
        headers: {"Content-Type": "application/json"},
      );
      print("response :$response");
      if (kDebugMode) {
        print("getProblemsResponse UserId: ${GetStorage().read("UserID")}");
        print(
          "getProblemsResponse request_params: ${json.encode({"UserId": GetStorage().read("UserID")})}",
        );
        print("getProblemsResponse Status Code: ${response.statusCode}");
        print("getProblemsResponse  Body: ${response}");
        print("getProblemsResponse  Body: ${response.body}");
      }
      final body = json.decode(response.body);
      if (response.statusCode == 200) {
        var user = GetAllProblemModel.fromJson(body);
        return user;
      } else {
        if (body["Error"] != null && body["Error"].isNotEmpty) {
          var user = GetAllProblemModel.fromJson(body);
          return user;
        }
      }
    } catch (e) {
      print("getProblemsResponse error: $e");
    }
    throw Exception("Error fetching getProblemsResponse");
  }
}
