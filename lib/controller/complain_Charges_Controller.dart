import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/add_Solve_Custom_Model.dart';
import '../model/add_Solve_model.dart';
import '../model/add_complain_image_model.dart';
import '../model/add_complain_sign_model.dart';
import '../model/brand_Model.dart';
import '../model/complain_Charges_Child_Model.dart';
import '../model/getSolveByID_Model.dart';
import '../model/item_Model.dart';
import '../ui/complain/complain_List.dart';

class ComplainChargesController extends GetxController {
  // Text Controllers
  TextEditingController solveDateController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController discController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  TextEditingController serviceChargeController = TextEditingController(
    text: "0.00",
  );
  TextEditingController discountController = TextEditingController(
    text: "0.00",
  );
  TextEditingController roundOffController = TextEditingController(
    text: "0.00",
  );
  TextEditingController receivedAmountController = TextEditingController(
    text: "0.00",
  );

  RxList<AddSolveModel> addSolve = <AddSolveModel>[].obs;
  late Future<AddSolveModel> addSolveModelObs;
  RxList<GetSolveByIDModel> getSolveByID = <GetSolveByIDModel>[].obs;
  late Future<GetSolveByIDModel> getSolveByIDModelObs;

  RxList<ItemModel> itemModel = <ItemModel>[].obs;
  late Future<ItemModel> itemModelObs;

  RxList<BrandModel> brandModel = <BrandModel>[].obs;
  late Future<BrandModel> brandModelObs;
  RxList<AddSolveComplainImageModel> addComplainImage = <AddSolveComplainImageModel>[].obs;
  late Future<AddSolveComplainImageModel> addComplainImageObs;

RxList<AddSolveComplainSignModel> addSignComplainImage = <AddSolveComplainSignModel>[].obs;
  late Future<AddSolveComplainSignModel> addSignComplainImageObs;

  // Loading
  RxBool isLoading = false.obs;
  RxBool isLoading1 = false.obs;
  RxBool isLoading2 = false.obs;
  RxBool isLoading3 = false.obs;
  RxBool isLoading4 = false.obs;
  RxBool isLoading5 = false.obs;

  // Selection
  RxString selectedItem = "".obs;
  RxString selectedItemID = "".obs;
  RxString selectedBrand = "".obs;
  RxString selectedBrandID = "".obs;
  RxString selectedUser = "Select".obs;
  String? selectedUserID = "";
  // Edit Mode
  RxBool isEditMode = false.obs;
  RxString editSrNo = "".obs;

  // Discount Sign (+ or -)
  RxString discountSign = "".obs; // "+" or "-"

  // Item List
  RxList<ChargeItem> itemList = <ChargeItem>[].obs;

  // Summary
  RxDouble totalAmount = 0.0.obs;
  RxDouble cgstAmt = 0.0.obs;
  RxDouble sgstAmt = 0.0.obs;
  RxDouble serviceCharge = 0.0.obs;
  RxDouble discount = 0.0.obs;
  RxDouble roundOff = 0.0.obs;
  RxDouble grandTotal = 0.0.obs;
  RxDouble receivedAmount = 0.0.obs;
  RxDouble remainingAmount = 0.0.obs;

  static const double cgstRate = 0.09;
  static const double sgstRate = 0.09;
  RxString? signatureBase64 = "".obs;
  RxString image = "".obs;     // For URL from API
  File? selectedFile;          // For locally picked file
  var image1 = "".obs;     // For URL from API
  File? selectedFile1;          // For locally picked file
  String generatedOtp = "";
  DateTime? otpTime;
  RxString currentContactNo = "".obs;
  RxString currentComplainNo = "".obs;
  SolveAddModel? pendingSolveModel;
  String pendingFrom = "Add";
  RxInt otpSeconds = 120.obs; // 2 minutes
  Timer? otpTimer;
  String otpMobile = "";
  @override
  void onInit() {
    super.onInit();

    // Auto calculate amount when Qty, Rate, or Discount changes
    quantityController.addListener(calculateAmount);
    rateController.addListener(calculateAmount);
    discController.addListener(calculateAmount);
  }

  // PUBLIC method - now UI can call it safely
  void calculateAmount() {
    double qty = double.tryParse(quantityController.text) ?? 0.0;
    double rate = double.tryParse(rateController.text) ?? 0.0;
    double disc = double.tryParse(discController.text) ?? 0.0;

    double baseAmount = qty * rate;
    double finalAmount = baseAmount;

    if (discountSign.value == "+") {
      finalAmount = baseAmount + disc;
    } else if (discountSign.value == "-") {
      finalAmount = baseAmount - disc;
    }

    amountController.text = finalAmount.toStringAsFixed(2);
  }

  // Calculate single item - now stores actual signed discount
  ChargeItem _calculateItem({
    required String srNo,
    required String itemId,
    required String itemName,
    required String brandId,
    required String brandName,
    required double qty,
    required double rate,
    required double rawDiscount, // positive value entered by user
    required String sign, // "+" or "-"
  }) {
    double actualDiscount = sign == "+" ? rawDiscount : -rawDiscount;

    double amount =
        (qty * rate) + actualDiscount; // + if extra charge, - if discount
    double cgst = amount * cgstRate;
    double sgst = amount * sgstRate;
    double netAmount = amount + cgst + sgst;

    return ChargeItem(
      srNo: srNo,
      itemId: itemId,
      itemName: itemName,
      brandId: brandId,
      brandName: brandName,
      qty: qty,
      rate: rate,
      discount: actualDiscount, // stores -100 if discount, +100 if extra
      amount: amount,
      cgst: cgst,
      sgst: sgst,
      igst: 0.0,
      netAmount: netAmount,
    );
  }

  // void addOrUpdateItem() {
  //   double qty = double.tryParse(quantityController.text) ?? 0.0;
  //   double rate = double.tryParse(rateController.text) ?? 0.0;
  //   double disc = double.tryParse(discController.text) ?? 0.0;
  //   String sign = discountSign.value.isEmpty
  //       ? "-"
  //       : discountSign.value; // default to subtract if none
  //
  //   // if (qty <= 0 || rate <= 0) {
  //   //   Get.snackbar(
  //   //     "Error",
  //   //     "Please enter valid quantity and rate",
  //   //     backgroundColor: Colors.red,
  //   //     colorText: Colors.white,
  //   //   );
  //   //   return;
  //   // }
  //
  //   ChargeItem newItem = _calculateItem(
  //     srNo: isEditMode.value
  //         ? editSrNo.value
  //         : (itemList.length + 1).toString(),
  //     itemId: selectedItemID.value,
  //     itemName: selectedItem.value,
  //     brandId: selectedBrandID.value,
  //     brandName: selectedBrand.value,
  //     qty: qty,
  //     rate: rate,
  //     rawDiscount: disc,
  //     sign: sign,
  //   );
  //
  //   if (isEditMode.value) {
  //     int index = itemList.indexWhere((e) => e.srNo == editSrNo.value);
  //     if (index != -1) itemList[index] = newItem;
  //   } else {
  //     itemList.add(newItem);
  //   }
  //
  //   resetForm();
  //   calculateSummary();
  // }
  void addOrUpdateItem() {
    double qty = double.tryParse(quantityController.text) ?? 0.0;
    double rate = double.tryParse(rateController.text) ?? 0.0;
    double disc = double.tryParse(discController.text) ?? 0.0;

    String sign = discountSign.value.isEmpty ? "-" : discountSign.value;

    // ✅ Duplicate Check
    bool isDuplicate = itemList.any((e) =>
    e.itemId == selectedItemID.value &&
        e.brandId == selectedBrandID.value &&
        (!isEditMode.value || e.srNo != editSrNo.value));

    if (isDuplicate) {
      Get.snackbar(
        "Duplicate Item",
        "This Item + Brand is already added",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    ChargeItem newItem = _calculateItem(
      srNo: isEditMode.value
          ? editSrNo.value
          : (itemList.length + 1).toString(),
      itemId: selectedItemID.value,
      itemName: selectedItem.value,
      brandId: selectedBrandID.value,
      brandName: selectedBrand.value,
      qty: qty,
      rate: rate,
      rawDiscount: disc,
      sign: sign,
    );

    if (isEditMode.value) {
      int index = itemList.indexWhere((e) => e.srNo == editSrNo.value);
      if (index != -1) itemList[index] = newItem;
    } else {
      itemList.add(newItem);
    }

    resetForm();
    calculateSummary();
  }
  void editItem(ChargeItem item) {
    isEditMode.value = true;
    editSrNo.value = item.srNo;

    selectedItem.value = item.itemName;
    selectedItemID.value = item.itemId;
    selectedBrand.value = item.brandName;
    selectedBrandID.value = item.brandId;

    quantityController.text = item.qty.toString();
    rateController.text = item.rate.toStringAsFixed(2);
    discController.text = item.discount.abs().toStringAsFixed(2);
    discountSign.value = item.discount >= 0 ? "+" : "-";

    calculateAmount(); // Triggers live update
  }

  void deleteItem(String srNo) {
    itemList.removeWhere((e) => e.srNo == srNo);
    for (int i = 0; i < itemList.length; i++) {
      itemList[i].srNo = (i + 1).toString();
    }
    calculateSummary();
  }

  void calculateSummary() {
    totalAmount.value = itemList.fold(0.0, (sum, e) => sum + e.amount);
    cgstAmt.value = itemList.fold(0.0, (sum, e) => sum + e.cgst);
    sgstAmt.value = itemList.fold(0.0, (sum, e) => sum + e.sgst);

    serviceCharge.value = double.tryParse(serviceChargeController.text) ?? 0.0;
    discount.value = double.tryParse(discountController.text) ?? 0.0;
    roundOff.value = double.tryParse(roundOffController.text) ?? 0.0;
    receivedAmount.value = double.tryParse(receivedAmountController.text) ?? 0.0;

    double gross = totalAmount.value + cgstAmt.value + sgstAmt.value;
    grandTotal.value = gross + serviceCharge.value - discount.value + roundOff.value;
    remainingAmount.value = grandTotal.value - receivedAmount.value;
  }

  void resetForm() {
    isEditMode.value = false;
    editSrNo.value = "";
    selectedItem.value = "";
    selectedBrand.value = "";
    quantityController.clear();
    rateController.clear();
    discController.clear();
    amountController.clear();
    discountSign.value = "";
    remarksController.clear();
    selectedFile1 = null;
    image1.value = "";
    selectedFile = null;
    image.value = "";

    // Do NOT clear summary fields
    // serviceChargeController.clear(); → keep values
    // discountController.clear();
    // roundOffController.clear();
    // receivedAmountController.clear();
  }

  @override
  void onClose() {
    quantityController.removeListener(calculateAmount);
    rateController.removeListener(calculateAmount);
    discController.removeListener(calculateAmount);

    solveDateController.dispose();
    quantityController.dispose();
    rateController.dispose();
    discController.dispose();
    amountController.dispose();
    remarksController.dispose();
    serviceChargeController.dispose();
    discountController.dispose();
    roundOffController.dispose();
    // receivedAmountController.dispose();

    super.onClose();
  }

  // void addSolveCall(
  //     SolveAddModel addSolveModel,
  //     // String complainId,
  //     // String userId,
  //     // String solveDate,
  //     // String remarks,
  //     // String total,
  //     // String serviceCharges,
  //     // String generalDiscount,
  //     // String roundOf,
  //     // String roundOfAmt,
  //     // String grandTotal,
  //     // String receivedAmt,
  //     // String remainingAmt,
  //     // List<Map<String, dynamic>> complainAssignDetailsJson,
  //   String from,
  // ) {
  //   isLoading5(true);
  //   addSolveModelObs = APICall().addSolveResponse(
  //     addSolveModel.complainId!,
  //     addSolveModel.userId!,
  //     addSolveModel.solveDate!,
  //     addSolveModel.remarks!,
  //     addSolveModel.total!,
  //     addSolveModel.serviceCharges!,
  //     addSolveModel.generalDiscount!,
  //     addSolveModel.roundOf!,
  //     addSolveModel.roundOfAmt!,
  //     addSolveModel.grandTotal!,
  //     addSolveModel.receivedAmt!,
  //     addSolveModel.remainingAmt!,
  //     addSolveModel.complainAssignDetailsJson,
  //     // complainId,
  //     // userId,
  //     // solveDate,
  //     // remarks,
  //     // total,
  //     // serviceCharges,
  //     // generalDiscount,
  //     // roundOf,
  //     // roundOfAmt,
  //     // grandTotal,
  //     // receivedAmt,
  //     // remainingAmt,
  //     // complainAssignDetailsJson,
  //   );
  //   addSolveModelObs.then((value) {
  //     addSolve.add(value);
  //     isLoading5(false);
  //     update();
  //     if (value.status == 200) {
  //       Get.off(ComplainList());
  //       Get.snackbar(
  //         'Alert',
  //         AppStrings.EDIT_DATA.toString(),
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
  //         " Solve Source Not Found",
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
  // void addSolveCall(
  //     SolveAddModel addSolveModel,
  //     String from,
  //     ) {
  //   isLoading5(true);
  //
  //   addSolveModelObs = APICall().addSolveResponse(
  //     addSolveModel.complainId!,
  //     addSolveModel.userId!,
  //     addSolveModel.solveDate!,
  //     addSolveModel.remarks!,
  //     addSolveModel.total!,
  //     addSolveModel.serviceCharges!,
  //     addSolveModel.generalDiscount!,
  //     addSolveModel.roundOf!,
  //     addSolveModel.roundOfAmt!,
  //     addSolveModel.grandTotal!,
  //     addSolveModel.receivedAmt!,
  //     addSolveModel.remainingAmt!,
  //     addSolveModel.complainAssignDetailsJson,
  //   );
  //
  //   addSolveModelObs.then((value) {
  //     addSolve.add(value);
  //     isLoading5(false);
  //     update();
  //
  //     if (value.status == 200) {
  //       String complainId = value.data![0].complainId.toString();
  //
  //       /// IMAGE FIRST
  //       if (addSolveModel.SelectFile != null) {
  //         addSolveImageCall(
  //           addSolveModel.SelectFile1,
  //           complainId,
  //         );
  //       }
  //       /// ONLY SIGN
  //       else if (addSolveModel.SelectFile1 != null) {
  //         addSignSolveImageCall(
  //           addSolveModel.SelectFile1,
  //           complainId,
  //         );
  //       }
  //       /// NO IMAGE & NO SIGN
  //       else {
  //         Get.snackbar(
  //           'Alert',
  //           'Solve Added Successfully',
  //           mainButton: TextButton(
  //             onPressed: () => Get.back(),
  //             child:  Text(
  //               'Close',
  //               style: TextStyle(
  //                   color: AppColors.white, fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           icon:  Icon(Icons.notification_add, color: AppColors.white),
  //           colorText: AppColors.white,
  //           backgroundColor: Colors.green,
  //         );
  //
  //         Get.offAll(ComplainList());
  //       }
  //     } else {
  //       Get.snackbar(
  //         'Alert',
  //         AppStrings.NOT_DATA.toString(),
  //         mainButton: TextButton(
  //           onPressed: () => Get.back(),
  //           child:  Text(
  //             'Close',
  //             style:
  //             TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         icon:  Icon(Icons.notification_add, color: AppColors.white),
  //         colorText: AppColors.white,
  //         backgroundColor: Colors.red,
  //       );
  //     }
  //   });
  // }
  void addSolveCall(SolveAddModel addSolveModel, String from,) {
    isLoading5(true);

    addSolveModelObs = APICall().addSolveResponse(
      addSolveModel.complainId!,
      addSolveModel.userId!,
      addSolveModel.solveDate!,
      addSolveModel.remarks!,
      addSolveModel.total!,
      addSolveModel.serviceCharges!,
      addSolveModel.generalDiscount!,
      addSolveModel.roundOf!,
      addSolveModel.roundOfAmt!,
      addSolveModel.grandTotal!,
      addSolveModel.receivedAmt!,
      addSolveModel.remainingAmt!,
      addSolveModel.complainAssignDetailsJson,
    );

    addSolveModelObs.then((value) async {
      addSolve.add(value);
      isLoading5(false);
      update();

      if (value.status == 200) {
        String complainId = value.data![0].complainId.toString();
        String ContactNo = "91${currentContactNo.value}";

       // ✅ SEND SMS HERE (THIS IS THE PLACE)
       //  await SmsService.sendSolvedSms(
       //    mobile: currentContactNo.value,
       //    complainNo: currentComplainNo.value,
       //  );
        print("testing send solve");
        print("testing send solve currentComplainNo${ContactNo}");


        /// ✅ UPLOAD SOLVE IMAGE
        if (addSolveModel.SelectFile != null) {
           addSolveImageCall(
            addSolveModel.SelectFile, // ✅ CORRECT
            complainId,
          );
        }
        print("addSolveModel.SelectFile-->${addSolveModel.SelectFile}");

        /// ✅ UPLOAD SIGN IMAGE
        if (addSolveModel.SelectFile1 != null) {
           addSignSolveImageCall(
            addSolveModel.SelectFile1,
            complainId,
          );
        }
        print("addSolveModel.SelectFile1-->${addSolveModel.SelectFile1}");
        /// ✅ FINAL SUCCESS
        Get.snackbar(
          'Alert',
          'Solve Added Successfully',
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child:  Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon:  Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.green,
        );

        Get.offAll(ComplainList());
      } else {
        Get.snackbar(
          'Alert',
          AppStrings.NOT_DATA.toString(),
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child:  Text(
              'Close',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          icon:  Icon(Icons.notification_add, color: AppColors.white),
          colorText: AppColors.white,
          backgroundColor: Colors.red,
        );
      }
    });
  }

  // String generateOtp() {
  //   return (100000 + Random().nextInt(900000)).toString();
  // }

  // void showOtpDialog() {
  //   TextEditingController otpCtrl = TextEditingController();
  //
  //   startOtpTimer();
  //
  //   Get.defaultDialog(
  //     barrierDismissible: false,
  //     title: "Verify OTP",
  //     content: Obx(() => Column(
  //       children: [
  //         TextField(
  //           controller: otpCtrl,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(hintText: "Enter OTP"),
  //         ),
  //         SizedBox(height: 10),
  //         Text(
  //           "Time left: ${otpSeconds.value} sec",
  //           style: TextStyle(color: Colors.red),
  //         ),
  //       ],
  //     )),
  //     textConfirm: "Confirm",
  //     onConfirm: () {
  //       if (otpCtrl.text != generatedOtp) {
  //         Get.snackbar("Error", "Invalid OTP",
  //             snackPosition: SnackPosition.TOP,
  //             backgroundColor: Colors.red,
  //             colorText: Colors.white);
  //         return;
  //       }
  //
  //       otpTimer?.cancel();
  //       Get.back();
  //
  //       /// ✅ OTP VERIFIED → SOLVE
  //       addSolveCall(pendingSolveModel!, pendingFrom);
  //     },
  //   );
  // }
  // void showOtpDialog() {
  //   TextEditingController otpCtrl = TextEditingController();
  //
  //   startOtpTimer(); // 🔥 MUST CALL HERE EVERY TIME
  //
  //   Get.defaultDialog(
  //     barrierDismissible: false,
  //     title: "Verify OTP",
  //     content: Obx(() => Column(
  //       children: [
  //         TextField(
  //           controller: otpCtrl,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(hintText: "Enter OTP"),
  //         ),
  //         SizedBox(height: 10),
  //         Text(
  //           "Time left: ${otpSeconds.value} sec",
  //           style: TextStyle(color: Colors.red),
  //         ),
  //         Card(
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //             children: [
  //               Text(
  //                 currentContactNo.value,
  //                 style: TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //               Card(
  //                 child: IconButton(
  //                   icon: Icon(Icons.call, color: Colors.green),
  //                   onPressed: () {
  //                     launchUrl(
  //                       Uri.parse("tel:${ currentContactNo.value}"),
  //                     );
  //                   },
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //
  //     ),
  //     ),
  //     textConfirm: "Confirm",
  //     onConfirm: () {
  //       if (otpCtrl.text != generatedOtp) {
  //         Get.snackbar(
  //           "Error",
  //           "Invalid OTP",
  //           snackPosition: SnackPosition.TOP,
  //           backgroundColor: Colors.red,
  //           colorText: Colors.white,
  //         );
  //         return;
  //       }
  //
  //       otpTimer?.cancel();
  //       Get.back();
  //
  //
  //       addSolveCall(pendingSolveModel!, pendingFrom);
  //     },
  //
  //   );
  // }
  //
  // void startOtpTimer() {
  //   otpTimer?.cancel();
  //   otpSeconds.value = 120;
  //
  //   otpTimer?.cancel();
  //   otpTimer = Timer.periodic(Duration(seconds: 1), (timer) {
  //     otpSeconds.value--;
  //
  //     if (otpSeconds.value <= 0) {
  //       timer.cancel();
  //       Get.back(); // close OTP dialog
  //       showResendOtpDialog(); // 🔥 AUTO OPEN
  //     }
  //   });
  // }
  // Future<void> sendOtpAndVerify(
  //     SolveAddModel model,
  //     String from,
  //     ) async {
  //   pendingSolveModel = model;
  //   pendingFrom = from;
  //
  //   generatedOtp = generateOtp(); // ✅ ALWAYS GENERATE NEW
  //   otpTime = DateTime.now();     // ✅ RESET TIMER
  //
  //   // await SmsService.sendSolveOtp(
  //   //   mobile: currentContactNo.value,
  //   //   otp: generatedOtp!,
  //   // );
  //
  //   showOtpDialog();
  // }
  // void showResendOtpDialog() {
  //   TextEditingController mobCtrl = TextEditingController();
  //
  //   Get.defaultDialog(
  //     barrierDismissible: false,
  //     title: "OTP Expired",
  //     content: Column(
  //       children: [
  //         Text("Enter alternate mobile number"),
  //         SizedBox(height: 10),
  //         TextField(
  //           controller: mobCtrl,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(hintText: "Mobile No"),
  //         ),
  //       ],
  //     ),
  //     textConfirm: "Resend OTP",
  //     onConfirm: () async {
  //
  //       /// ✅ GENERATE NEW OTP
  //       generatedOtp = generateOtp();
  //       print("Resent OTP: $generatedOtp");
  //
  //       /// ✅ SEND OTP
  //       // await SmsService.sendSolveOtp(
  //       //   mobile: mobCtrl.text,
  //       //   otp: generatedOtp!,
  //       // );
  //
  //       Get.back();
  //
  //       /// 🔥 REOPEN OTP DIALOG (TIMER WILL RESTART)
  //       showOtpDialog();
  //     },
  //   );
  // }


  // void showResendOtpDialog() {
  //   TextEditingController mobCtrl = TextEditingController();
  //
  //   Get.defaultDialog(
  //     barrierDismissible: false,
  //     title: "OTP Expired",
  //     content: Column(
  //       children: [
  //         Text("Enter alternate mobile number"),
  //         SizedBox(height: 10),
  //         TextField(
  //           controller: mobCtrl,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(hintText: "Mobile No"),
  //         ),
  //       ],
  //     ),
  //     textConfirm: "Resend OTP",
  //     onConfirm: () async {
  //       generatedOtp = generateOtp();
  //       otpTime = DateTime.now();
  //       print("Resend OTP generated: $generatedOtp");
  //
  //       // await SmsService.sendSolveOtp(
  //       //   mobile: mobCtrl.text,
  //       //   otp: generatedOtp,
  //       // );
  //
  //       Get.back();
  //       showOtpDialog(); // 🔁 back to OTP verify
  //     },
  //   );
  // }
  // void showResendOtpDialog() {
  //   TextEditingController mobCtrl = TextEditingController();
  //
  //   Get.defaultDialog(
  //     barrierDismissible: false,
  //     title: "OTP Expired",
  //     content: Column(
  //       children: [
  //         Text("Resend OTP"),
  //         SizedBox(height: 10),
  //
  //         /// SAME NUMBER
  //         ElevatedButton(
  //           onPressed: () async {
  //             generatedOtp = generateOtp();
  //             print("Resend on Same Number -->${generatedOtp}");
  //
  //             // await SmsService.sendSolveOtp(
  //             //   mobile: otpMobile, // same number
  //             //   otp: generatedOtp,
  //             // );
  //
  //             Get.back();
  //             showOtpDialog();
  //           },
  //           child: Text("Resend on Same Number"),
  //         ),
  //
  //         SizedBox(height: 10),
  //         Text("OR"),
  //         SizedBox(height: 10),
  //
  //         /// ALTERNATE NUMBER
  //         TextField(
  //           controller: mobCtrl,
  //           keyboardType: TextInputType.number,
  //           decoration: InputDecoration(hintText: "Alternate Mobile No"),
  //         ),
  //       ],
  //     ),
  //     textConfirm: "Send OTP",
  //     onConfirm: () async {
  //       if (mobCtrl.text.isEmpty) {
  //         Get.snackbar("Error", "Enter mobile number");
  //         return;
  //       }
  //
  //       otpMobile = mobCtrl.text; // 🔥 update mobile
  //       generatedOtp = generateOtp();
  //       print("mobile number generatedOtp${generatedOtp}");
  //
  //       // await SmsService.sendSolveOtp(
  //       //   mobile: otpMobile,
  //       //   otp: generatedOtp,
  //       // );
  //
  //       Get.back();
  //       showOtpDialog();
  //     },
  //   );
  // }
  //
  //
  // void submitSolveWithOtp(SolveAddModel model, String from) async {
  //   pendingSolveModel = model;
  //   pendingFrom = from;
  //
  //   generatedOtp = generateOtp();
  //   otpTime = DateTime.now();
  //
  //   // await SmsService.sendSolveOtp(
  //   //   mobile: currentContactNo.value,
  //   //   otp: generatedOtp,
  //   // );
  //
  //   showOtpDialog();
  // }

  viewSolveDataCall(String ComplainId) async {
    isLoading4(true);
    getSolveByID.clear();
    itemList.clear(); // Clear any previous items

    getSolveByIDModelObs = APICall().viewSolveByIDResponse(ComplainId);

    await getSolveByIDModelObs.then((value) {
      if (value.data != null && value.data!.isNotEmpty) {
        getSolveByID.addAll(
          value.data!.map((data) => GetSolveByIDModel(data: [data])),
        );

        var d = value.data!.first; // SolveData object

        // Fill main fields
        solveDateController.text = d.solveDate?.toString() ?? "";
        remarksController.text = d.remarks?.toString() ?? "";
        serviceChargeController.text = (d.serviceCharges ?? 0.0).toStringAsFixed(2);
        discountController.text = (d.generalDiscount ?? 0.0).toStringAsFixed(2);
        roundOffController.text = (d.roundOfAmt ?? 0.0).toStringAsFixed(2);
        receivedAmountController.text = (d.receivedAmt ?? 0.0).toStringAsFixed(2);
        image.value = d.masterImage.toString();
        image1.value= d.masterSignature.toString();
        // === Load Child Items (solveChilds) ===
        // selectedUserID = d.userId.toString();
        // selectedUserName = d.userName.toString();

        if (d.solveChilds != null && d.solveChilds!.isNotEmpty) {
          int srNo = 1;
          for (var child in d.solveChilds!) {
            double qty = child.quantity ?? 0.0;
            double rate = child.rate ?? 0.0;

            // Use discAmt as the discount value (it can be positive or negative)
            double discAmt = child.discAmt ?? 0.0;

            // Determine sign for your UI logic
            String sign = discAmt >= 0 ? "+" : "-";
            double rawDiscount = discAmt.abs();

            // Base amount before tax = subAmt (or calculate as qty * rate - discount)
            double amount = child.subAmt ?? (qty * rate - discAmt);

            // Taxes
            double cgst = child.cTaxAmt ?? 0.0;
            double sgst = child.sTaxAmt ?? 0.0;
            double igst = child.iTaxAmt ?? 0.0;
            double netAmount = child.netAmt ?? 0.0;

            ChargeItem newItem = ChargeItem(
              srNo: srNo.toString(),
              itemId: child.itemID?.toString() ?? "",
              itemName: child.itemName ?? "",
              brandId: child.brandID?.toString() ?? "",
              brandName: child.brandName ?? "",
              qty: qty,
              rate: rate,
              discount: discAmt, // signed value (positive = extra charge, negative = discount)
              amount: amount,
              cgst: cgst,
              sgst: sgst,
              igst: igst,
              netAmount: netAmount,
            );

            itemList.add(newItem);
            srNo++;
          }
        }
      }

      // Re-calculate summary totals after loading items
      calculateSummary();

      isLoading4(false);
      update();
    }).catchError((error) {
      isLoading4(false);
      update();
      print("Error loading solve data: $error");
    });
  }
  getBrandCall(String ItemID) async {
    isLoading3(true);
    brandModelObs = APICall().getBrandResponse(ItemID);
    brandModelObs.then((value) {
      brandModel.clear();
      if (value.data != null) {
        brandModel.addAll(
          value.data!.map((data) => BrandModel(data: [data])),
        );
      }
      isLoading3(false);
      update();
    });
  }

  getItemCall() async {
    isLoading3(true);
    itemModelObs = APICall().getItemResponse();
    itemModelObs.then((value) {
      itemModel.clear();
      if (value.data != null) {
        itemModel.addAll(
          value.data!.map((data) => ItemModel(data: [data])),
        );
      }
      isLoading3(false);
      update();
    });
  }
  void addSolveImageCall(File? data, String? id) {
    isLoading(true);
    addComplainImageObs = APICall().addSolveImageResponse(data, id);
    addComplainImageObs.then((value) {
      addComplainImage.clear();
      addComplainImage.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        // timerController.startTimer();
        Get.snackbar('Alert', "Solve Image Uploaded Successfully",
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);

      //  Get.off(ComplainList());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
        // GetStorage().write("id", "");
      }
    });
  }
  void addSignSolveImageCall(File? data, String? id) {
    isLoading(true);
    addSignComplainImageObs = APICall().addSolveSignImageResponse(data, id);
    addSignComplainImageObs.then((value) {
      addSignComplainImage.clear();
      addSignComplainImage.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        // timerController.startTimer();
        Get.snackbar('Alert', "Sign Image Uploaded Successfully",
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.green);
     //   Get.off(ComplainList());
      } else {
        Get.snackbar('Alert', value.message.toString(),
            mainButton: TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Close',
                style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
              ),
            ),
            icon: Icon(Icons.notification_add, color: AppColors.white),
            colorText: AppColors.white,
            backgroundColor: Colors.red);
        // GetStorage().write("id", "");
      }
    });
  }
}
