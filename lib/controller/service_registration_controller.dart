import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/model/GetSalesDataBySerialNo_Model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/GetAllServiceRegistration_Model.dart';
import '../model/GetAllServiceType_Model.dart';
import '../model/GetServiceAssignByID_Model.dart';
import '../model/GetServiceByID_Model.dart';
import '../model/GetServiceNo_Model.dart';
import '../model/ServiceSolve_Model.dart';
import '../model/ServiceWorkingStatus_Model.dart';
import '../model/add_ServiceAssign_Model.dart';
import '../model/add_service_model.dart';
import '../model/city_list_model.dart';
import '../model/deleteService_Model.dart';
import '../model/getAllUser_Model.dart';
import '../ui/service/service_list.dart';

class ServiceRegistrationController extends GetxController {
  TextEditingController serviceNumberController = TextEditingController();
  TextEditingController serviceDateController = TextEditingController();
  TextEditingController purchaseDateController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController contactNoController = TextEditingController();
  TextEditingController contactPersonController = TextEditingController();
  TextEditingController totalBlocksController = TextEditingController();
  TextEditingController complainTypeController = TextEditingController();
  TextEditingController otherProblemController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController engineerNameController = TextEditingController();
  TextEditingController assignDateController = TextEditingController();
  TextEditingController packageChargesController = TextEditingController();
  TextEditingController remarksChargesController = TextEditingController();
  TextEditingController defaultContactNameController = TextEditingController();
  TextEditingController defaultContactNoController = TextEditingController();
  TextEditingController mangersLongPersonController = TextEditingController();
  TextEditingController totalLiftsController = TextEditingController();
  TextEditingController serialNoController = TextEditingController();
  TextEditingController dealerNameController = TextEditingController();
  TextEditingController warehouseController = TextEditingController();
  TextEditingController itemNameController = TextEditingController();
  TextEditingController brandNameController = TextEditingController();
  TextEditingController salesDateController = TextEditingController();
  TextEditingController customerNameController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController serviceCustomerNameController = TextEditingController();

  RxList<AddServiceModel> addService = <AddServiceModel>[].obs;
  late Future<AddServiceModel> addServiceObs;

  RxList<GetAllServiceRegistrationModel> getAllServiceRegistrationList =
      <GetAllServiceRegistrationModel>[].obs;
  late Future<GetAllServiceRegistrationModel> getAllServiceRegistrationObs;
  RxList<GetServiceNoModel> serviceNo = <GetServiceNoModel>[].obs;
  late Future<GetServiceNoModel> serviceNoObs;
  RxList<GetServiceByIDModel> viewServiceByID = <GetServiceByIDModel>[].obs;
  late Future<GetServiceByIDModel> viewServiceByIDObs;

  RxList<GetServiceAssignByIDModel> getServiceAssignByIDList =
      <GetServiceAssignByIDModel>[].obs;
  late Future<GetServiceAssignByIDModel> getServiceAssignByIDObs;
  RxList<AddServiceAssignModel> addServiceAssign =
      <AddServiceAssignModel>[].obs;
  late Future<AddServiceAssignModel> addServiceAssignObs;
  RxList<GetAllServiceTypeModel> getAllServiceTypeList =
      <GetAllServiceTypeModel>[].obs;
  late Future<GetAllServiceTypeModel> getAllServiceTypeObs;
  RxList<DeleteServiceModel> deleteService = <DeleteServiceModel>[].obs;
  late Future<DeleteServiceModel> deleteServiceObs;

  RxList<ServiceWorkingStatusModel> workingStatusList =
      <ServiceWorkingStatusModel>[].obs;
  late Future<ServiceWorkingStatusModel> workingStatusObs;
  RxList<ServiceSolveModel> solveService = <ServiceSolveModel>[].obs;
  late Future<ServiceSolveModel> solveServiceObs;
  RxList<GetAllUserModel> userList = <GetAllUserModel>[].obs;
  late Future<GetAllUserModel> userObs;
  RxList<GetSalesDataBySerialNoModel> salesDataBySerialNoList =
      <GetSalesDataBySerialNoModel>[].obs;
  late Future<GetSalesDataBySerialNoModel> salesDataBySerialNoObs;
  RxList<CityListModel> cityList = <CityListModel>[].obs;
  late Future<CityListModel> cityListObs;

  RxBool isLoading = false.obs;
  RxBool isLoading1 = false.obs;
  RxBool isLoading2 = false.obs;
  RxBool isLoading3 = false.obs;
  RxBool isLoading4 = false.obs;
  RxBool isLoading5 = false.obs;
  RxBool isLoading6 = false.obs;
  RxBool isLoading7 = false.obs;
  RxBool isLoading8 = false.obs;
  RxBool isLoading9 = false.obs;
  RxBool isLoading10 = false.obs;
  RxBool isLoading11 = false.obs;
  RxList<UserData> selectedMangerUsers = <UserData>[].obs;
  List<String> selectedMangerUserIds = [];
  RxList<String> selectedMangerLongPersonList =
      <String>[].obs; // selected names
  List<String> selectedMangerLongPersonIDList = []; // selected IDs
  RxList<String> selectedServiceTypeList = <String>[].obs; // selected names
  List<String> selectedServiceTypeIDList = []; // selected IDs
  RxString assignedUserId = "".obs;
  RxBool isContactNoFound = false.obs;
  RxString companyAddress = "".obs;
  RxString latitude = "".obs;
  RxString longitude = "".obs;

  RxString selectedCompany = "Select Company".obs;
  // String? selectedCompanyID = "";
  var selectedCompanyID = "".obs;
  RxString currentComplainId = "".obs;

  RxString selectedState = "Select State".obs;
  String? selectedStateID = "";

  RxString selectedComplainType = "Select ComplainType".obs;
  String? selectedComplainTypeID = "";

  RxString selectedContactNo = "Select ContactNo".obs;
  String? selectedContactNoID = "";

  RxString selectedUser = "Select".obs;
  String? selectedUserID = "";
  RxString selectedManagerLongPerson = "Select".obs;
  String? selectedManagerLongPersonID = "";
  RxString selectedPackage = "Select Package".obs;
  String? selectedPackageID = "";

  RxString selectedCity = "Select City".obs;
  int selectedCityID = 0;

  final List<String> statusList = ["Pending", "Solve"];

  final Map<String, String> statusModeMap = {"Pending": "0", "Solve": "1"};
  String? editProblemIDs;

  RxString status = "Pending".obs;

  /// ✅ DEFAULT STATUS ID
  String statusId = "0";
  RxString currentAssignContactNo = "".obs;
  RxString currentContactNo = "".obs;
  final List<String> priorityList = ["Low", "Medium", "High", "Emergency"];
  String priorityId = "1";
  RxString priorityStatus = "Select".obs;

  int compID = 0;
  int dealerID = 0;
  int itemID = 0;
  int brandID = 0;

  final Map<String, String> priorityModeMap = {
    "Low": "1",
    "Medium": "2",
    "High": "3",
    "Emergency": "4",
  };
  @override
  void onInit() {
    super.onInit();

    /// Ensure default mapping
    statusId = statusModeMap[status.value] ?? "0";
  }

  void onMultiServiceTypeSelected(List<String> values) {
    selectedServiceTypeList.assignAll(values);
    selectedServiceTypeIDList.clear();

    final allTypes = getAllServiceTypeList.expand((e) => e.data ?? []).toList();

    for (var name in values) {
      final match = allTypes.firstWhere(
        (x) => x.serviceTypeName == name,
        orElse: () => null,
      );

      if (match != null) {
        selectedServiceTypeIDList.add(match.serviceTypeId.toString());
      }
    }

    update();
  }

  void onMultiMangerLongPersonSelected(List<String> values) {
    selectedMangerLongPersonList.assignAll(values);
    selectedMangerLongPersonIDList.clear();

    final allTypes = userList.expand((e) => e.data ?? []).toList();

    for (var name in values) {
      final match = allTypes.firstWhere(
        (x) => x.userName == name,
        orElse: () => null,
      );

      if (match != null) {
        selectedMangerLongPersonIDList.add(match.userId.toString());
        print("Selected IDs: $selectedMangerLongPersonIDList");
      }
    }

    update();
  }
  // void onManagersSelected(List<UserData> users) {
  //   selectedMangerUsers.assignAll(users);
  //
  //   selectedMangerUserIds =
  //       users.map((e) => e.userId.toString()).toList();
  //
  //   print("Selected IDs: $selectedMangerUserIds");
  // }
  // void onMultiMangerLongPersonSelected(List<String> values) {
  //   selectedMangerLongPersonList.assignAll(values);
  //   selectedMangerLongPersonIDList.clear();
  //
  //   final allUsers =
  //   userList.expand((e) => e.data ?? []).toList();
  //
  //   for (var name in values) {
  //     final match = allUsers.firstWhereOrNull(
  //           (x) => x.userName == name,
  //     );
  //
  //     if (match != null && match.userId != null) {
  //       selectedMangerLongPersonIDList.add(match.userId!);
  //     }
  //   }
  //
  //   print("Selected IDs: $selectedMangerLongPersonIDList");
  //   update();
  // }

  void viewServiceRegistrationObsCall(String complainId) async {
    isLoading2(true);
    update();

    try {
      final response =
      await APICall().viewServiceByIDResponse(complainId);

      if (response.succeeded == true &&
          response.data != null &&
          response.data!.isNotEmpty) {

        final data = response.data!.first;

        // ✅ BASIC FIELDS
        serviceNumberController.text = data.serviceNo?.toString() ?? "";

        serviceDateController.text = data.serviceDate ?? "";

        salesDateController.text = data.salesDate ?? "";

        serialNoController.text = data.serialNo ?? "";

        addressController.text = data.address ?? "";

        pincodeController.text = data.pincode ?? "";

        mobileNoController.text = data.mobileNo ?? "";

        serviceCustomerNameController.text = data.serviceCustomerName ?? "";

        // ✅ COMPANY
        compID = data.comId ?? 0;
        warehouseController.text = data.companyName ?? "";
     //   selectedCompanyID.value = (data.comId ?? 0).toString();

        // ✅ DEALER
        dealerID = data.dealerComId ?? 0;
        dealerNameController.text = data.dealerCompanyName ?? "";


        // ✅ ITEM (IMPORTANT for TypeAhead)
        itemID = data.itemID ?? 0;
        itemNameController.text = data.itemName ?? "";

        // ✅ BRAND
        brandID = data.brandId ?? 0;
        brandNameController.text = data.brandName ?? "";

        // ✅ CITY
        selectedCityID = data.cityId ?? 0;
        selectedCity.value = data.cityName ?? "";

        // ✅ OPTIONAL (if you have these fields)
      //  contactNoController.text = data.mobileNo ?? "";

       // contactPersonController.text = data.serviceCustomerName ?? "";

        update();
        print("✅ Service Loaded Successfully");

      } else {
        Get.snackbar(
          "Error",
          "Service not found",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }

    } catch (e) {
      print("❌ Error: $e");

      Get.snackbar(
        "Error",
        "Failed to load Service",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

    isLoading2(false);
    update();
  }

  void addServiceCall(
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
    String from,
  ) {
    isLoading1(true);
    addServiceObs = APICall().addServiceResponse(
      serviceId,
      serviceNo,
      serviceDate,
      comId,
      dealerComId,
      address,
      pincode,
      mobileNo,
      serviceCustomerName,
      serialNo,
      salesDate,
      itemID,
      brandId,
        cityId
    );
    addServiceObs.then((value) {
      addService.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        Get.off(ServiceListScreen());
        Get.snackbar(
          'Alert',
          AppStrings.ADD_DATA.toString(),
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
          backgroundColor: Colors.green,
        );

        /// ✅ ADD THIS LINE HERE (THIS IS THE ANSWER)
        // SmsService.sendComplaintRegisteredSMS(
        //   mobile: ContactNo,
        //   complainNo: ComplainNo,
        // );
        print("testing");
      } else if (value.status == 201) {
        /// ✅ GET COMPLAIN NO FROM RESPONSE
        // String newComplainNo =
        //     response.data?.first.complainNo.toString() ?? "";

        Get.snackbar(
          'Alert',
          " Service Source Not Found",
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

        print("testing");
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
      }
    });
  }

  void editServiceCall(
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
    String from,
  ) {
    isLoading1(true);
    addServiceObs = APICall().editServiceResponse(
      serviceId,
      serviceNo,
      serviceDate,
      comId,
      dealerComId,
      address,
      pincode,
      mobileNo,
      serviceCustomerName,
      serialNo,
      salesDate,
      itemID,
      brandId,
      cityId,
    );
    addServiceObs.then((value) {
      addService.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
        Get.off(ServiceListScreen());
        Get.snackbar(
          'Alert',
          AppStrings.EDIT_DATA.toString(),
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
          backgroundColor: Colors.green,
        );
        print("testing");
      } else if (value.status == 201) {
        Get.snackbar(
          'Alert',
          " Service Source Not Found",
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
        print("testing");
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
      }
    });
  }

  void addAssignCall(
    String serviceId,
    String assignUserId,
    String assigneDate,
    String assigneRemarks,
    String packageId,
    String packageCharges,
    String userName,
    String person,
    String from,
  ) {
    isLoading8(true);
    addServiceAssignObs = APICall().addServiceAssignResponse(
      serviceId,
      assignUserId,
      assigneDate,
      assigneRemarks,
      packageId,
      packageCharges,
      userName,
      person,
    );
    addServiceAssignObs.then((value) {
      addServiceAssign.add(value);
      isLoading8(false);
      update();
      if (value.status == 200) {
        //
        //
        // SmsService.sendServiceEngineerAssignedSms(
        //   mobile: currentContactNo.value, // service.contactNo
        //   engineerName: selectedUser.value,
        //    engineerMobile:currentAssignContactNo.value ,
        // );

        Get.back(); // close dialog

        Get.snackbar(
          "Assigned",
          "Service Engineer assigned & SMS sent successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          icon: Icon(Icons.check_circle, color: Colors.white),
        );
        Get.off(ServiceListScreen());
        Get.snackbar(
          'Alert',
          AppStrings.EDIT_DATA.toString(),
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
          backgroundColor: Colors.green,
        );
        print("testing");
      } else if (value.status == 201) {
        Get.snackbar(
          'Alert',
          " Assign Source Not Found",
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
        print("testing");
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
      }
    });
  }

  getUserCall() async {
    isLoading9(true);
    userObs = APICall().getAllUserResponse();
    userObs.then((value) {
      userList.clear();
      if (value.data != null) {
        userList.addAll(
          value.data!.map((data) => GetAllUserModel(data: [data])),
        );
      }
      isLoading9(false);
      update();
    });
  }

  Future<void> addWorkingStatusCall(String serviceId) async {
    try {
      isLoading11.value = true; // 🔥 START LOADING
      var response = await APICall().serviceWorkingStatusResponse(serviceId);

      if (response.status == 200 && response.succeeded == true) {
        // Force local update so Charges button shows immediately
        // for (var wrapper in getAllServiceRegistrationList) {
        //   if (wrapper.data != null) {
        //     for (var c in wrapper.data!) {
        //       if (c.serviceId.toString() == serviceId) {
        //         c.workingStatus = true;
        //         break;
        //       }
        //     }
        //   }
        // }

        // Force rebuild
        getAllServiceRegistrationList.refresh();
        // Get.to(ComplainList());
        getGetAllServiceRegistrationCall(
          "",
          // GetStorage().read("todayServiceList"),
          // "",
          // "",
          // "",
        );

        Get.snackbar(
          "Success",
          "Work started successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Failed",
          response.message ?? "Cannot start",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Network error",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading11.value = false; // 🔚 STOP LOADING
    }
  }

  String cleanAddress(String address) {
    return address
        .replaceAll("\n", " ")
        .replaceAll(",", " ")
        .replaceAll(RegExp(r'\s+'), " ")
        .trim();
  }

  Future<void> openCompanyMapByAddress(
    String address,
    String companyName,
  ) async {
    if (address.trim().isEmpty && companyName.trim().isEmpty) {
      Get.snackbar("Location", "Company location not available");
      return;
    }

    ///  Combine company name + address
    final String searchText = "$companyName, $address, India";
    print("MAP SEARCH => $searchText");

    ///  GET LAT / LONG (OPTIONAL – for printing)
    final latLong = await getLatLongFromAddress(address, companyName);

    if (latLong != null) {
      print("LATITUDE  => ${latLong['lat']}");
      print("LONGITUDE => ${latLong['lng']}");
    } else {
      print("LAT/LONG NOT FOUND");
    }

    ///  OPEN GOOGLE MAPS
    final String encodedQuery = Uri.encodeComponent(searchText);

    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$encodedQuery",
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      Get.snackbar("Error", "Could not open Google Maps");
    }
  }

  Future<Map<String, double>?> getLatLongFromAddress(
    String address,
    String companyName,
  ) async {
    try {
      final String query = "$companyName, $address, India";

      List<Location> locations = await locationFromAddress(query);

      if (locations.isNotEmpty) {
        return {
          "lat": locations.first.latitude,
          "lng": locations.first.longitude,
        };
      }
    } catch (e) {
      print("Geocoding error: $e");
    }
    return null;
  }

  Future<void> viewAssignDataCall(String serviceId) async {
    isLoading10(true);

    try {
      getServiceAssignByIDObs = APICall().viewServiceAssignByIDResponse(
        serviceId,
      );

      final value = await getServiceAssignByIDObs;

      getServiceAssignByIDList.clear();
      selectedMangerLongPersonList.clear();
      selectedMangerLongPersonIDList.clear();

      if (value.data != null && value.data!.isNotEmpty) {
        // Add data to list
        getServiceAssignByIDList.addAll(
          value.data!.map((data) => GetServiceAssignByIDModel(data: [data])),
        );

        final d = value.data!.first;

        // ---------- SINGLE USER ----------
        selectedUser.value = d.firstName ?? "Select User";
        selectedUserID = d.userId?.toString() ?? "";

        // ---------- PACKAGE ----------
        selectedPackage.value = d.packageName ?? "Select Package";
        selectedPackageID = d.packageId?.toString() ?? "";

        // ---------- FORM FIELDS ----------
        assignDateController.text = d.assigneDate ?? "";
        packageChargesController.text = d.packageCharges?.toString() ?? "0";
        remarksChargesController.text = d.assigneRemarks ?? "";

        assignedUserId.value = selectedUserID ?? "";

        // =====================================================
        // ============ MULTI USER (EDIT TIME) =================
        // =====================================================
        // if (d.person != null && d.person!.isNotEmpty) {
        //   final idList = d.person!
        //       .split(',')
        //       .map((e) => e.trim())
        //       .toList();
        //
        //   final List<UserData> allUsers =
        //   userList
        //       .expand<UserData>((e) => (e.data ?? []).cast<UserData>())
        //       .toList();
        //
        //   final List<UserData> selectedUsers = allUsers
        //       .where((u) => idList.contains(u.userId.toString()))
        //       .toList();
        //
        //   selectedMangerUsers.assignAll(selectedUsers);
        //
        //   selectedMangerUserIds =
        //       selectedUsers.map((e) => e.userId.toString()).toList();
        // }
        //
        // ---- SHOW NAMES IN UI (person) ----
        if (d.person != null && d.person!.isNotEmpty) {
          selectedMangerLongPersonList.assignAll(
            d.person!.split(',').map((e) => e.trim()).toList(),
          );
        }

        // ---- STORE IDS (userName contains IDs) ----
        if (d.userName != null && d.userName!.isNotEmpty) {
          selectedMangerLongPersonIDList.assignAll(
            d.userName!.split(',').map((e) => e.trim()).toList(),
          );
        }
      }
    } catch (e) {
      debugPrint("Error in viewAssignDataCall: $e");
    } finally {
      isLoading10(false);
      update();
    }
  }

  void getCityListData(String StateID) async {
    isLoading3(true);

    cityListObs = APICall().getCityListResponse(StateID);
    cityListObs.then((value) {
      if (value.data != null) {
        cityList.clear();
        cityList.addAll(value.data!.map((data) => CityListModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  // getSalesDataBySerialNoCall(String SerialNo) async {
  //   isLoading4(true);
  //   salesDataBySerialNoObs = APICall().getSalesDataBySerialNoResponse(SerialNo);
  //   salesDataBySerialNoObs.then((value) {
  //     salesDataBySerialNoList.clear();
  //     if (value.data != null) {
  //       salesDataBySerialNoList.addAll(
  //         value.data!.map((data) => GetSalesDataBySerialNoModel(data: [data])),
  //       );
  //     }
  //     isLoading4(false);
  //     update();
  //   });
  // }
  Future<void> getSalesDataBySerialNoCall(String serialNo) async {
    isLoading4(true);

    final value = await APICall().getSalesDataBySerialNoResponse(serialNo);

    if (value.data != null && value.data!.isNotEmpty) {
      final data = value.data!.first;

      // selectedCompany.value = data.companyName ?? "";
      // selectedCompanyID.value = data.comId.toString();
      compID = data.comId ?? 0;
      dealerID = data.dealerComId ?? 0;
      itemID = data.itemID ?? 0;
      brandID = data.brandId ?? 0;

      dealerNameController.text = data.dealerCompanyName ?? "";
      warehouseController.text = data.companyName ?? ""; // if API gives, assign here
      itemNameController.text = data.itemName ?? "";
      brandNameController.text = data.brandName ?? "";
      salesDateController.text = data.salesDate ?? "";

      print("compID$compID");
      print("dealerID$dealerID");
      print("itemID$itemID");
      print("brandID$brandID");
      print("dealerNameController$dealerNameController");
      print("warehouseController$warehouseController");
      print("itemNameController$itemNameController");
      print("brandNameController$brandNameController");
      print("salesDateController$salesDateController");
    } else {
      // ❌ Clear if no data found
      dealerNameController.clear();
      warehouseController.clear();
      itemNameController.clear();
      brandNameController.clear();
      salesDateController.clear();
    }

    isLoading4(false);
    update();
  }
  // Future<void> getSalesDataBySerialNoCall(String serialNo) async {
  //   isLoading4(true);
  //
  //   try {
  //     final value = await APICall().getSalesDataBySerialNoResponse(serialNo);
  //
  //     if (value.data != null && value.data!.isNotEmpty) {
  //       final data = value.data!.first;
  //
  //       // ✅ SET IDS
  //       compID = data.comId ?? 0;
  //       dealerID = data.dealerComId ?? 0;
  //       itemID = data.itemID ?? 0;
  //       brandID = data.brandId ?? 0;
  //
  //       // ✅ SET UI DATA
  //       dealerNameController.text = data.dealerCompanyName ?? "";
  //       warehouseController.text = data.companyName ?? "";
  //       itemNameController.text = data.itemName ?? "";
  //       brandNameController.text = data.brandName ?? "";
  //       salesDateController.text = data.salesDate ?? "";
  //
  //       print("Data Loaded");
  //     } else {
  //       // ❌ CLEAR DATA
  //       dealerNameController.clear();
  //       warehouseController.clear();
  //       itemNameController.clear();
  //       brandNameController.clear();
  //       salesDateController.clear();
  //
  //       // 🔥 SHOW SNACKBAR
  //       Get.snackbar(
  //         "Not Found",
  //         "No data found for this Serial No",
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //         snackPosition: SnackPosition.TOP,
  //       );
  //     }
  //   } catch (e) {
  //     // 🔥 ERROR SNACKBAR
  //     Get.snackbar(
  //       "Error",
  //       "Something went wrong",
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   }
  //
  //   isLoading4(false);
  //   update();
  // }
  void bindSelectedProblemsFromIDs() {
    if (editProblemIDs == null || editProblemIDs!.isEmpty) return;

    selectedServiceTypeList.clear();
    selectedServiceTypeIDList.clear();

    final allTypes = getAllServiceTypeList.expand((e) => e.data ?? []).toList();
    final ids = editProblemIDs!.split(",");

    for (var id in ids) {
      final match = allTypes.firstWhere(
        (x) => x.complainTypeId.toString() == id.trim(),
        orElse: () => null,
      );

      if (match != null) {
        selectedServiceTypeIDList.add(match.complainTypeId.toString());
        selectedServiceTypeList.add(match.complainTypeName ?? "");
      }
    }

    update();
  }

  getGetAllServiceRegistrationCall(
    String SearchKeyword,
    // String TodayService,
    // String OverdueService,
    // String TodaySolveService,
    // String Status,
  ) async {
    isLoading5(true);
    getAllServiceRegistrationObs = APICall().getServiceRegistrationResponse(
      SearchKeyword,
      // TodayService,
      // OverdueService,
      // TodaySolveService,
      // Status,
    );
    getAllServiceRegistrationObs.then((value) {
      getAllServiceRegistrationList.clear();
      if (value.data != null) {
        getAllServiceRegistrationList.addAll(
          value.data!.map(
            (data) => GetAllServiceRegistrationModel(data: [data]),
          ),
        );
      }
      isLoading5(false);
      update();
    });
  }

  void calculateAge(DateTime pick) {
    DateTime today = DateTime.now();

    int years = today.year - pick.year;
    int months = today.month - pick.month;
    int days = today.day - pick.day;

    // Adjust days
    if (days < 0) {
      months--;
      days += DateTime(today.year, today.month, 0).day;
    }

    // Adjust months
    if (months < 0) {
      years--;
      months += 12;
    }

    ageController.text = "${years}Y ${months}M ${days}D";
  }

  deleteServiceCAll(String serviceId) async {
    isLoading7(true);
    try {
      deleteServiceObs = APICall().deleteServiceResponse(serviceId);
      deleteServiceObs.then((value) {
        deleteService.clear();
        isLoading7(false);
        update();

        if (value.status == 200) {
          print("Service deleted Successfully");
          Get.offAll(ServiceListScreen());
          Get.snackbar(
            'Alert',
            "Service deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete Service",
            colorText: AppColors.white,
            backgroundColor: Colors.orange,
          );
        }
      });
    } catch (e) {
      isLoading7(false);
      print("Exception in deleteServiceCAll: $e");
      Get.snackbar(
        "Error",
        "Failed to delete Service",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  Future<String> generateServiceNo() async {
    try {
      final response = await APICall().getServiceNoResponse();

      if (response.data != null && response.data!.isNotEmpty) {
        serviceNumberController.text = response.data![0].serviceNo.toString();
        return serviceNumberController.text; // Return last Lead No
      }
      return "001";
    } catch (e) {
      print("Error generating Service No: $e");
      return "001"; // Fallback value
    }
  }

  clearLead() {
    serviceNumberController.clear();
    serviceDateController.clear();
    purchaseDateController.clear();
    addressController.clear();
    companyNameController.clear();
    contactNoController.clear();
    contactPersonController.clear();
    totalBlocksController.clear();
    complainTypeController.clear();
    otherProblemController.clear();
    ageController.clear();
    selectedServiceTypeList.clear();
    selectedCompanyID.value = "";
    selectedStateID = "";
    selectedComplainTypeID = "";
    selectedContactNoID = "";
    selectedUserID = "";
    statusId = "0";
    selectedCompany.value = "Select Company";
    selectedState.value = "Select State";
    selectedComplainType.value = "Select ComplainType";
    selectedContactNo.value = "Select ContactNo";
    selectedUser.value = "Select";
    status.value = "Pending";
    selectedPackage.value = "Select Package";
    selectedPackageID = "";
    selectedStateID = "";
    selectedComplainTypeID = "";
    selectedContactNoID = "";
    selectedUserID = "";
    statusId = "";
    
    selectedCity.value = "Select City";

    remarksChargesController.clear();
    packageChargesController.clear();
    assignDateController.clear();
    engineerNameController.clear();
    defaultContactNoController.clear();
    defaultContactNameController.clear();
    addressController.clear();
    serialNoController.clear();
    pincodeController.clear();
    mobileNoController.clear();
    serviceCustomerNameController.clear();
    dealerNameController.clear();
    brandNameController.clear();
    itemNameController.clear();
    salesDateController.clear();

    update();
  }

  void clearAssignForm() {
    selectedPackage.value = "Select Package";
    selectedUser.value = "Select User";
    remarksChargesController.clear();
    packageChargesController.clear();
    selectedPackageID = "";
    selectedUserID = "";
    assignDateController.clear();
  }


}
