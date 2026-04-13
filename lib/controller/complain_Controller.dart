import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/model/getAllProblem_Model.dart';
import 'package:gmapp/model/getServiceDataBySerialNo_Model.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_Assign_Model.dart';
import '../model/add_Complain_Model.dart';
import '../model/deleteComplain_Model.dart';
import '../model/geetAssignByID_Model.dart';
import '../model/getAllCompany_Model.dart';
import '../model/getAllComplainRegistration_Model.dart';
import '../model/getAllComplainType_Model.dart';
import 'package:http/http.dart' as http;

import '../model/getAllPackage_Model.dart';
import '../model/getAllUser_Model.dart';
import '../model/getComplainByID_Model.dart';
import '../model/getComplainDataByContactNo_Model.dart';
import '../model/getComplainData_Model.dart';
import '../model/item_Model.dart';
import '../model/workingStatus_Model.dart';
import '../ui/complain/complain_List.dart';

class ComplainController extends GetxController {
  // ServiceRegistrationController serviceRegistrationController = Get.find<ServiceRegistrationController>();

  TextEditingController complainNumberController = TextEditingController();
  TextEditingController complainDateController = TextEditingController();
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
  TextEditingController customerNameController = TextEditingController();
  TextEditingController serialNoController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController itemTextController = TextEditingController();
  RxList<AddComplainModel> addComplain = <AddComplainModel>[].obs;
  late Future<AddComplainModel> addComplainObs;

  RxList<GetComplainDataModel> getComplainDataList =
      <GetComplainDataModel>[].obs;
  late Future<GetComplainDataModel> getComplainDataObs;
  RxList<GetAllCompanyModel> companyList = <GetAllCompanyModel>[].obs;
  late Future<GetAllCompanyModel> companyListObs;
  RxList<GetAllComplainTypeModel> complainTypeList =
      <GetAllComplainTypeModel>[].obs;
  late Future<GetAllComplainTypeModel> complainTypeObs;

  RxList<GetComplainByIDModel> getComplainByIDList =
      <GetComplainByIDModel>[].obs;
  late Future<GetComplainByIDModel> getComplainByIDObs;

  RxList<GetAllComplainRegistrationModel> getAllComplainRegistrationList =
      <GetAllComplainRegistrationModel>[].obs;
  late Future<GetAllComplainRegistrationModel> getAllComplainRegistrationObs;
  RxList<GetComplainDataByContactNoModel> getComplainDataByContactNoList =
      <GetComplainDataByContactNoModel>[].obs;
  late Future<GetComplainDataByContactNoModel> getComplainDataByContactNoObs;
  RxList<DeleteComplainModel> deleteComplainList = <DeleteComplainModel>[].obs;
  late Future<DeleteComplainModel> deleteComplainObs;
  RxList<GetAllUserModel> userList = <GetAllUserModel>[].obs;
  late Future<GetAllUserModel> userObs;
  RxList<GetAllPackageModel> packageList = <GetAllPackageModel>[].obs;
  late Future<GetAllPackageModel> packageObs;
  RxList<GetAssignByIDModel> getAssignByIDList = <GetAssignByIDModel>[].obs;
  late Future<GetAssignByIDModel> getAssignByIDObs;
  RxList<AddAssignModel> addAssign = <AddAssignModel>[].obs;
  late Future<AddAssignModel> addAssignObs;
  RxList<WorkingStatusModel> workingStatusList = <WorkingStatusModel>[].obs;
  late Future<WorkingStatusModel> workingStatusObs;
  RxList<ItemModel> itemModel = <ItemModel>[].obs;
  late Future<ItemModel> itemModelObs;
  RxList<GetAllProblemModel> getAllProblemList = <GetAllProblemModel>[].obs;
  late Future<GetAllProblemModel> getAllProblemObs;

  RxList<GetServiceDataBySerialNoModel> getServiceDataBySerialNoList =
      <GetServiceDataBySerialNoModel>[].obs;
  late Future<GetServiceDataBySerialNoModel> getServiceDataBySerialNoObs;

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

  RxList<String> selectedComplainTypeList = <String>[].obs; // selected names
  List<String> selectedComplainTypeIDList = []; // selected IDs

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
  RxString selectedItem = "".obs;
  RxString selectedItemID = "".obs;
  RxString selectedUser = "Select".obs;
  String? selectedUserID = "";
  RxString selectedPackage = "Select Package".obs;
  String? selectedPackageID = "";
  final List<String> statusList = ["Pending", "Solve"];

  final Map<String, String> statusModeMap = {"Pending": "0", "Solve": "1"};
  String? editProblemIDs;

  RxString status = "Pending".obs;

  /// ✅ DEFAULT STATUS ID
  String statusId = "0";
  RxString currentAssignContactNo = "".obs;
  RxString currentContactNo = "".obs;

  int itemID = 0;
  int serviceID = 0;
  @override
  void onInit() {
    super.onInit();

    /// Ensure default mapping
    statusId = statusModeMap[status.value] ?? "0";
  }

  // void onMultiComplainTypeSelected(List<String> values) {
  //   selectedComplainTypeList.value = values;
  //
  //   selectedComplainTypeIDList.clear();
  //
  //   for (var name in values) {
  //     var selected = complainTypeList.firstWhere(
  //       (e) => e.data!.first.complainTypeName == name,
  //     );
  //
  //     selectedComplainTypeIDList.add(
  //       selected.data!.first.complainTypeId.toString(),
  //     );
  //   }
  //
  //   update();
  // }
  // void onMultiComplainTypeSelected(List<String> values) {
  //   selectedComplainTypeList.value = values;
  //
  //   selectedComplainTypeIDList.clear();
  //
  //   for (var name in values) {
  //     var selected = complainTypeList.firstWhere(
  //       (e) => e.data!.first.complainTypeName == name,
  //     );
  //
  //     selectedComplainTypeIDList.add(
  //       selected.data!.first.complainTypeId.toString(),
  //     );
  //   }
  //
  //   update();
  // }
  void onMultiComplainTypeSelected(List<String> values) {
    selectedComplainTypeList.assignAll(values);
    selectedComplainTypeIDList.clear();

    final allTypes = complainTypeList.expand((e) => e.data ?? []).toList();

    for (var name in values) {
      final match = allTypes.firstWhere(
        (x) => x.complainTypeName == name,
        orElse: () => null,
      );

      if (match != null) {
        selectedComplainTypeIDList.add(match.complainTypeId.toString());
      }
    }

    update();
  }

  void viewComplainRegistrationObsCall(String complainId) async {
    isLoading2(true);
    update();

    try {
      final response = await APICall().viewComplainByIDResponse(complainId);

      if (response.succeeded == true &&
          response.data != null &&
          response.data!.isNotEmpty) {

        final data = response.data!.first;

        // ✅ BASIC FIELDS
        complainNumberController.text = data.complainNo?.toString() ?? "";
        complainDateController.text = data.complainDate ?? "";
        customerNameController.text = data.customerName ?? "";
        mobileNoController.text = data.mobileNo ?? "";
        addressController.text = data.address ?? "";
        serialNoController.text = data.serialNo ?? "";

        // ✅ ITEM
        itemID = data.itemID ?? 0;
        itemTextController.text = data.itemName ?? "";

        // ✅ SERVICE
        serviceID = data.serviceId ?? 0;

        // ✅ PROBLEM & REMARKS
        otherProblemController.text = data.otherProblem ?? "";
        remarksController.text = data.remarks ?? "";

        print("Complain Loaded Successfully");
      } else {
        Get.snackbar(
          "Error",
          "Complain not found",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Error: $e");
      Get.snackbar(
        "Error",
        "Failed to load complain",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

    isLoading2(false);
    update();
  }

  void addComplainCall(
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
    String from,
  ) {
    isLoading1(true);
    addComplainObs = APICall().addComplainResponse(
      complainId,
      complainNo,
      serviceId,
      complainDate,
      address,
      mobileNo,
      customerName,
      serialNo,
      itemID,
      otherProblem,
      remarks,
    );
    addComplainObs.then((value) {
      addComplain.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
         Get.off(ComplainList());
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
        // /// ✅ ADD THIS LINE HERE (THIS IS THE ANSWER)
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
          " Complain Source Not Found",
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

  void editComplainCall(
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
    String from,
  ) {
    isLoading1(true);
    addComplainObs = APICall().editComplainResponse(
      complainId,
      complainNo,
      serviceId,
      complainDate,
      address,
      mobileNo,
      customerName,
      serialNo,
      itemID,
      otherProblem,
      remarks,
    );
    addComplainObs.then((value) {
      addComplain.add(value);
      isLoading1(false);
      update();
      if (value.status == 200) {
         Get.off(ComplainList());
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
          " Complain Source Not Found",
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

  // void addVisitImageCall(File? data, String? id) {
  //   isLoading(true);
  //   addVisitImageObs = APICall().addVisitImageResponse(data, id);
  //   addVisitImageObs.then((value) {
  //     addVisitImage.clear();
  //     addVisitImage.add(value);
  //     isLoading(false);
  //     update();
  //     if (value.status == 200) {
  //       timerController.startTimer();
  //       Get.snackbar('Alert', "Visit Started Successfully",
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child: Text(
  //               'Close',
  //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.green);
  //       GetStorage().write("id", "");
  //       getCompanyBitListData(selectBit.value);
  //       Get.off(() => CompanyListScreen(selectedBit: selectBit.value));
  //     } else {
  //       Get.snackbar('Alert', value.message.toString(),
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child: Text(
  //               'Close',
  //               style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon: Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.red);
  //       GetStorage().write("id", "");
  //     }
  //   });
  // }
  void addAssignCall(
    String complainId,
    String AssignUserId,
    String assigneDate,
    String assigneRemarks,
    String packageId,
    String packageCharges,
    String from,
  ) {
    isLoading8(true);
    addAssignObs = APICall().addAssignResponse(
      complainId,
      AssignUserId,
      assigneDate,
      assigneRemarks,
      packageId,
      packageCharges,
    );
    addAssignObs.then((value) {
      addAssign.add(value);
      isLoading8(false);
      update();
      if (value.status == 200) {
        //
        //  SmsService.sendEngineerAssignedSMS(
        //   mobile: currentContactNo.value, // complain.contactNo
        //   engineerName: selectedUser.value,
        //   engineerMobile: currentAssignContactNo.value,
        // );

        Get.back(); // close dialog

        Get.snackbar(
          "Assigned",
          "Service Engineer assigned successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          icon: Icon(Icons.check_circle, color: Colors.white),
        );
         Get.off(ComplainList());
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
  //
  // void addWorkingStatusCall(String complainId) {
  //   isLoading1(true);
  //   workingStatusObs = APICall().workingStatusResponse(complainId);
  //   workingStatusObs.then((value) {
  //     workingStatusList.add(value);
  //     isLoading1(false);
  //     update();
  //     if (value.status == 200) {
  //       Get.off(ComplainList());
  //       Get.snackbar(
  //         'Alert',
  //         AppStrings.ADD_DATA.toString(),
  //         mainButton: TextButton(
  //           onPressed: () {
  //             Get.back();
  //           },
  //           child: Text(
  //             'Close',
  //             style: TextStyle(
  //               color: AppColors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //         icon: Icon(Icons.notification_add, color: AppColors.white),
  //         colorText: AppColors.white,
  //         backgroundColor: Colors.green,
  //       );
  //       print("testing");
  //     } else if (value.status == 201) {
  //       Get.snackbar(
  //         'Alert',
  //         " Working status Not Found",
  //         mainButton: TextButton(
  //           onPressed: () {
  //             Get.back();
  //           },
  //           child: Text(
  //             'Close',
  //             style: TextStyle(
  //               color: AppColors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //         icon: Icon(Icons.notification_add, color: AppColors.white),
  //         colorText: AppColors.white,
  //         backgroundColor: Colors.red,
  //       );
  //       print("testing");
  //     } else {
  //       Get.snackbar(
  //         'Alert',
  //         AppStrings.NOT_DATA.toString(),
  //         mainButton: TextButton(
  //           onPressed: () {
  //             Get.back();
  //           },
  //           child: Text(
  //             'Close',
  //             style: TextStyle(
  //               color: AppColors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //         icon: Icon(Icons.notification_add, color: AppColors.white),
  //         colorText: AppColors.white,
  //         backgroundColor: Colors.red,
  //       );
  //     }
  //   });
  // }
 // Add these properties if not already present
  Future<void> addWorkingStatusCall(String complainId) async {
    try {
      isLoading11.value = true; // 🔥 START LOADING
      var response = await APICall().workingStatusResponse(complainId);

      if (response.status == 200 && response.succeeded == true) {
        // Force local update so Charges button shows immediately
        for (var wrapper in getAllComplainRegistrationList) {
          if (wrapper.data != null) {
            for (var c in wrapper.data!) {
              if (c.complainId.toString() == complainId) {
                c.workingStatus = true;
                break;
              }
            }
          }
        }

        // Force rebuild
        getAllComplainRegistrationList.refresh();
         Get.to(ComplainList());
        getGetAllComplainRegistrationCall(
          "",
          GetStorage().read("todayComplainList"),
          "",
          "",
          "",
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

  // getComplainDataCall(String comId) async {
  //   isLoading5(true);
  //   getComplainDataObs = APICall().getComplainDataResponse(comId);
  //
  //   getComplainDataObs.then((value) {
  //     getComplainDataList.clear();
  //
  //     if (value.data != null) {
  //       getComplainDataList.addAll(
  //         value.data!.map((data) => GetComplainDataModel(data: [data])),
  //       );
  //
  //       var d = value.data!.first;
  //
  //       contactPersonController.text = d.contactName ?? "";
  //       addressController.text = d.cmpAddress ?? "";
  //       contactNoController.text = d.contactNo ?? "";
  //       totalBlocksController.text = d.totalBlock?.toString() ?? "";
  //       purchaseDateController.text = d.purchaseDate ?? "";
  //       defaultContactNameController.text = d.defaultContactName ?? "";
  //       defaultContactNoController.text = d.defaultContactNo ?? "";
  //
  //
  //       if (d.purchaseDate != null && d.purchaseDate!.isNotEmpty) {
  //         DateTime purchaseDate = DateFormat(
  //           'dd-MM-yyyy',
  //         ).parse(d.purchaseDate!);
  //         DateTime today = DateTime.now();
  //
  //         int years = today.year - purchaseDate.year;
  //         int months = today.month - purchaseDate.month;
  //         int days = today.day - purchaseDate.day;
  //
  //         // Adjust days
  //         if (days < 0) {
  //           months--;
  //           days += DateTime(today.year, today.month, 0).day;
  //         }
  //
  //         // Adjust months
  //         if (months < 0) {
  //           years--;
  //           months += 12;
  //         }
  //
  //         ageController.text = "${years}Y ${months}M ${days}D";
  //       }
  //     }
  //
  //     isLoading5(false);
  //     update();
  //   });
  // }
  getComplainDataCall(String comId) async {
    isLoading5(true);

    var value = await APICall().getComplainDataResponse(comId);

    if (value.data != null && value.data!.isNotEmpty) {
      var d = value.data!.first;

      /// Always fill company based fields
      addressController.text = d.cmpAddress ?? "";
      totalBlocksController.text = d.totalBlock?.toString() ?? "";
      purchaseDateController.text = d.purchaseDate ?? "";
      defaultContactNameController.text = d.defaultContactName ?? "";
      defaultContactNoController.text = d.defaultContactNo ?? "";
      contactNoController.text = d.contactNo ?? "";
      contactPersonController.text = d.contactName ?? "";
      // serviceRegistrationController.addressController.text = d.cmpAddress ?? "";

      companyAddress.value = d.cmpAddress ?? "";

      /// ⚠️ Contact person only auto fill when contact no NOT found
      if (!isContactNoFound.value) {
        contactPersonController.text = d.contactName ?? "";
      }

      /// AGE
      if (d.purchaseDate != null && d.purchaseDate!.isNotEmpty) {
        DateTime purchaseDate = DateFormat('dd-MM-yyyy').parse(d.purchaseDate!);
        calculateAge(purchaseDate);
      }
    }

    isLoading5(false);
    update();
  }

  String cleanAddress(String address) {
    return address
        .replaceAll("\n", " ")
        .replaceAll(",", " ")
        .replaceAll(RegExp(r'\s+'), " ")
        .trim();
  }

  Future<void> openCompanyMapByAddress(String address, String companyName,) async {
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

  Future<Map<String, double>?> getLatLongFromAddress(String address, String companyName,) async {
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

  viewAssignDataCall(String ComplainId) async {
    isLoading10(true);
    getAssignByIDObs = APICall().viewAssignByIDResponse(ComplainId);

    getAssignByIDObs.then((value) {
      getAssignByIDList.clear();

      if (value.data != null) {
        getAssignByIDList.addAll(
          value.data!.map((data) => GetAssignByIDModel(data: [data])),
        );

        var d = value.data!.first;

        selectedUser.value = d.firstName ?? "Select User";
        selectedUserID = d.assignUserId.toString();

        selectedPackage.value = d.packageName ?? "Select Package";
        selectedPackageID = d.packageId.toString();

        assignDateController.text = d.assigneDate ?? "";
        packageChargesController.text = d.packageCharges.toString();
        remarksChargesController.text = d.assigneRemarks ?? "";

        assignedUserId.value = selectedUserID!;
      }

      isLoading10(false);
      update();
    });
  }

  getCompanyCall() async {
    isLoading5(true);
    companyListObs = APICall().getAllCompanyResponse();
    companyListObs.then((value) {
      companyList.clear();
      if (value.data != null) {
        companyList.addAll(
          value.data!.map((data) => GetAllCompanyModel(data: [data])),
        );
        //   serviceRegistrationController.addressController.text = value.data![0].cmpAddress.toString();
      }
      isLoading5(false);
      update();
    });
  }

  getComplainTypeCall() async {
    isLoading4(true);
    complainTypeObs = APICall().getAllComplainTypeResponse();
    complainTypeObs.then((value) {
      complainTypeList.clear();
      if (value.data != null) {
        complainTypeList.addAll(
          value.data!.map((data) => GetAllComplainTypeModel(data: [data])),
        );
      }
      isLoading4(false);
      update();
    });
  }

  void bindSelectedProblemsFromIDs() {
    if (editProblemIDs == null || editProblemIDs!.isEmpty) return;

    selectedComplainTypeList.clear();
    selectedComplainTypeIDList.clear();

    final allTypes = complainTypeList.expand((e) => e.data ?? []).toList();
    final ids = editProblemIDs!.split(",");

    for (var id in ids) {
      final match = allTypes.firstWhere(
        (x) => x.complainTypeId.toString() == id.trim(),
        orElse: () => null,
      );

      if (match != null) {
        selectedComplainTypeIDList.add(match.complainTypeId.toString());
        selectedComplainTypeList.add(match.complainTypeName ?? "");
      }
    }

    update();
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

  getPackageCall() async {
    isLoading9(true);
    packageObs = APICall().getAllPackageResponse();
    packageObs.then((value) {
      packageList.clear();
      if (value.data != null) {
        packageList.addAll(
          value.data!.map((data) => GetAllPackageModel(data: [data])),
        );
      }
      isLoading9(false);
      update();
    });
  }

  getGetAllComplainRegistrationCall(String SearchKeyword,
    String TodayComplain,
    String OverdueComplain,
    String TodaySolveComplain,
    String Status,
  ) async {
    isLoading5(true);
    getAllComplainRegistrationObs = APICall().getComplainRegistrationResponse(
      SearchKeyword,
      TodayComplain,
      OverdueComplain,
      TodaySolveComplain,
      Status,
    );
    getAllComplainRegistrationObs.then((value) {
      getAllComplainRegistrationList.clear();
      if (value.data != null) {
        getAllComplainRegistrationList.addAll(
          value.data!.map(
            (data) => GetAllComplainRegistrationModel(data: [data]),
          ),
        );
      }
      isLoading5(false);
      update();
    });
  }

  // getGetAllComplainContactNoCall(String contactNo) async {
  //   isLoading7(true);
  //
  //   var value = await APICall().getComplainDataByContactNoResponse(contactNo);
  //
  //   getComplainDataByContactNoList.clear();
  //
  //   if (value.data != null && value.data!.isNotEmpty) {
  //     // Add response data
  //     getComplainDataByContactNoList.addAll(
  //       value.data!.map(
  //         (data) => GetComplainDataByContactNoModel(data: [data]),
  //       ),
  //     );
  //
  //     /// ===========================
  //     ///  AUTO FILL FORM FIELDS
  //     /// ===========================
  //     var d = value.data!.first;
  //
  //     contactPersonController.text = d.contactName ?? "";
  //     addressController.text = d.cmpAddress ?? "";
  //     totalBlocksController.text = d.totalBlock?.toString() ?? "";
  //     purchaseDateController.text = d.purchaseDate ?? "";
  //     selectedCompany.value = d.companyName ?? "";
  //     selectedCompanyID.value = d.comId?.toString() ?? "";
  //     defaultContactNameController.text = d.defaultContactName ?? "";
  //     defaultContactNoController.text = d.defaultContactNo ?? "";
  //
  //
  //     /// AGE CALCULATION
  //     if (d.purchaseDate != null && d.purchaseDate!.isNotEmpty) {
  //       try {
  //         DateTime date = DateFormat("dd-MM-yyyy").parse(d.purchaseDate!);
  //         calculateAge(date);
  //       } catch (e) {}
  //     }
  //   } else {
  //     /// ===========================
  //     ///  NO DATA FOUND → CLEAR FIELDS
  //     /// ===========================
  //     contactPersonController.clear();
  //     addressController.clear();
  //     totalBlocksController.clear();
  //     purchaseDateController.clear();
  //     ageController.clear();
  //     selectedCompany.value = "";
  //   }
  //
  //   isLoading7(false);
  //   update();
  // }
  getGetAllComplainContactNoCall(String contactNo) async {
    isLoading7(true);

    var value = await APICall().getComplainDataByContactNoResponse(contactNo);

    getComplainDataByContactNoList.clear();

    if (value.data != null && value.data!.isNotEmpty) {
      isContactNoFound.value = true;

      var d = value.data!.first;

      /// AUTO SELECT COMPANY
      selectedCompany.value = d.companyName ?? "";
      selectedCompanyID.value = d.comId?.toString() ?? "";

      /// AUTO FILL
      contactPersonController.text = d.contactName ?? "";
      addressController.text = d.cmpAddress ?? "";
      totalBlocksController.text = d.totalBlock?.toString() ?? "";
      purchaseDateController.text = d.purchaseDate ?? "";
      defaultContactNameController.text = d.defaultContactName ?? "";
      defaultContactNoController.text = d.defaultContactNo ?? "";

      /// AGE
      if (d.purchaseDate != null && d.purchaseDate!.isNotEmpty) {
        DateTime date = DateFormat("dd-MM-yyyy").parse(d.purchaseDate!);
        calculateAge(date);
      }
    } else {
      isContactNoFound.value = false;

      contactPersonController.clear();
      // defaultContactNameController.clear();
      // defaultContactNoController.clear();
      ageController.clear();
      purchaseDateController.clear();
    }

    isLoading7(false);
    update();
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

  deleteComplainCAll(String complainId) async {
    isLoading7(true);
    try {
      deleteComplainObs = APICall().deleteComplainResponse(complainId);
      deleteComplainObs.then((value) {
        deleteComplainList.clear();
        isLoading7(false);
        update();

        if (value.status == 200) {
          print("Complain deleted Successfully");
          Get.offAll(ComplainList());
          Get.snackbar(
            'Alert',
            "Complain deleted Successfully",
            colorText: AppColors.white,
            backgroundColor: Colors.green,
          );
        } else {
          print("Error: Unknown response");
          Get.snackbar(
            "Error",
            "Failed to delete Complain",
            colorText: AppColors.white,
            backgroundColor: Colors.orange,
          );
        }
      });
    } catch (e) {
      isLoading7(false);
      print("Exception in deleteComplainCAll: $e");
      Get.snackbar(
        "Error",
        "Failed to delete Complain",
        colorText: AppColors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> getServiceDataBySerialNoCall(String serialNo) async {
    isLoading4(true);

    final value = await APICall().getServiceDataBySerialNoResponse(serialNo);

    if (value.data != null && value.data!.isNotEmpty) {
      final data = value.data!.first;

      // ✅ AUTO FILL
      itemID = data.itemID ?? 0;
      serviceID = data.serviceId ?? 0;
      mobileNoController.text = data.mobileNo ?? "";
      itemTextController.text = data.itemName ?? "";
      customerNameController.text = data.serviceCustomerName ?? "";
      addressController.text = data.address ?? "";

      print("itemID: $itemID");
      print("mobileNoController: ${mobileNoController.text}");
      print("itemTextController: ${itemTextController.text}");
      print("customerNameController: ${customerNameController.text}");
      print("addressController: ${addressController.text}");
    } else {
      // ❌ CLEAR if no data
      mobileNoController.clear();
      itemTextController.clear();
      customerNameController.clear();
      addressController.clear();
    }

    isLoading4(false);
    update();
  }

  Future<String> generateComplainNo() async {
    try {
      final response = await APICall().getComplainNoResponse();

      if (response.data != null && response.data!.isNotEmpty) {
        complainNumberController.text = response.data![0].complainNo.toString();
        return complainNumberController.text; // Return last Lead No
      }
      return "001";
    } catch (e) {
      print("Error generating Lead No: $e");
      return "001"; // Fallback value
    }
  }

  getItemCall() async {
    isLoading3(true);
    itemModelObs = APICall().getItemResponse();
    itemModelObs.then((value) {
      itemModel.clear();
      if (value.data != null) {
        itemModel.addAll(value.data!.map((data) => ItemModel(data: [data])));
      }
      isLoading3(false);
      update();
    });
  }

  getProblemsCall() async {
    isLoading3(true);
    getAllProblemObs = APICall().getProblemsResponse();
    getAllProblemObs.then((value) {
      getAllProblemList.clear();
      if (value.data != null) {
        getAllProblemList.addAll(
          value.data!.map((data) => GetAllProblemModel(data: [data])),
        );
      }
      isLoading3(false);
      update();
    });
  }

  clearComplainForm() {
    complainNumberController.clear();
    mobileNoController.clear();
    itemTextController.clear();
    customerNameController.clear();
    addressController.clear();
    remarksController.clear();
    complainDateController.clear();
    complainTypeController.clear();
    itemID = 0;
    serviceID = 0;
    selectedComplainTypeList.clear();
    selectedComplainTypeIDList.clear();
    otherProblemController.clear();
    serialNoController.clear();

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
