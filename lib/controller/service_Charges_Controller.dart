import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../common/app_string.dart';
import '../model/GetServiceSolveByID_Model.dart';
import '../model/ServiceSignatureUpload_Model.dart';
import '../model/ServiceSolve_Model.dart';
import '../model/ServiceimgUpload_Model.dart';
import '../model/add_Solve_Custom_Model.dart';
import '../model/complain_Charges_Child_Model.dart';
import '../model/service_Charges_Child_Model.dart';
import '../model/service_solve_child_model.dart';
import '../ui/service/service_list.dart';

class ServiceChargesController extends GetxController{
  // Text Controllers
  TextEditingController solveDateController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController discController = TextEditingController();
  TextEditingController amountController = TextEditingController(text: "0.00");
  TextEditingController remarksController = TextEditingController();
  TextEditingController blockController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController doneLiftController = TextEditingController();
  TextEditingController remainingLiftController = TextEditingController();
  TextEditingController totalLiftsController = TextEditingController();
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

  RxList<ServiceSolveModel> addSolve = <ServiceSolveModel>[].obs;
  late Future<ServiceSolveModel> addSolveModelObs;
  RxList<GetServiceSolveByIDModel> getSolveByID = <GetServiceSolveByIDModel>[].obs;
  late Future<GetServiceSolveByIDModel> getSolveByIDModelObs;


  RxList<ServiceimgUploadModel> addServiceImage = <ServiceimgUploadModel>[].obs;
  late Future<ServiceimgUploadModel> addServiceImageObs;

  RxList<ServiceSignatureUploadModel> addSignServiceImage = <ServiceSignatureUploadModel>[].obs;
  late Future<ServiceSignatureUploadModel> addSignServiceImageObs;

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
  int? editIndex;
  // Discount Sign (+ or -)
  RxString discountSign = "".obs; // "+" or "-"

  // Item List
  RxList<ServiceChargeItem> itemList = <ServiceChargeItem>[].obs;
  RxList<ServiceAssignItem> itemChargeList = <ServiceAssignItem>[].obs;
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
  ServiceSolveAddModel? pendingSolveModel;
  String pendingFrom = "Add";
  RxInt otpSeconds = 120.obs; // 2 minutes
  Timer? otpTimer;
  String otpMobile = "";
  @override
  void onInit() {
    super.onInit();
    doneLiftController.addListener(calculateRemainingLift);
    // Auto calculate amount when Qty, Rate, or Discount changes
    quantityController.addListener(calculateAmount);
    rateController.addListener(calculateAmount);
    discController.addListener(calculateAmount);
    receivedAmountController.addListener(() {
      calculateSummary();
    });
  }
  void calculateRemainingLift() {
    final int totalLift =
        int.tryParse(totalLiftsController.text) ?? 0;

    final int doneLift =
        int.tryParse(doneLiftController.text) ?? 0;

    int remaining = totalLift - doneLift;

    // avoid negative value
    if (remaining < 0) remaining = 0;

    remainingLiftController.text = remaining.toString();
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
  ServiceChargeItem _calculateItem({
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

    double amount = (qty * rate) + actualDiscount; // + if extra charge, - if discount
    double cgst = amount * cgstRate;
    double sgst = amount * sgstRate;
    double netAmount = amount + cgst + sgst;

    return ServiceChargeItem(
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
  //   ServiceChargeItem newItem = _calculateItem(
  //     srNo: isEditMode.value ? editSrNo.value : (itemList.length + 1).toString(),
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
  //
  // void editItem(ServiceChargeItem item) {
  //   isEditMode.value = true;
  //   editSrNo.value = item.srNo;
  //
  //   selectedItem.value = item.itemName;
  //   selectedItemID.value = item.itemId;
  //   selectedBrand.value = item.brandName;
  //   selectedBrandID.value = item.brandId;
  //
  //   quantityController.text = item.qty.toString();
  //   rateController.text = item.rate.toStringAsFixed(2);
  //   discController.text = item.discount.abs().toStringAsFixed(2);
  //   discountSign.value = item.discount >= 0 ? "+" : "-";
  //
  //   calculateAmount(); // Triggers live update
  // }
  //
  // void deleteItem(String srNo) {
  //   itemList.removeWhere((e) => e.srNo == srNo);
  //   for (int i = 0; i < itemList.length; i++) {
  //     itemList[i].srNo = (i + 1).toString();
  //   }
  //   calculateSummary();
  // }
  //
  // void calculateSummary() {
  //   totalAmount.value = itemList.fold(0.0, (sum, e) => sum + e.amount);
  //   cgstAmt.value = itemList.fold(0.0, (sum, e) => sum + e.cgst);
  //   sgstAmt.value = itemList.fold(0.0, (sum, e) => sum + e.sgst);
  //
  //   serviceCharge.value = double.tryParse(serviceChargeController.text) ?? 0.0;
  //   discount.value = double.tryParse(discountController.text) ?? 0.0;
  //   roundOff.value = double.tryParse(roundOffController.text) ?? 0.0;
  //   receivedAmount.value = double.tryParse(receivedAmountController.text) ?? 0.0;
  //
  //   double gross = totalAmount.value + cgstAmt.value + sgstAmt.value;
  //   grandTotal.value = gross + serviceCharge.value - discount.value + roundOff.value;
  //   remainingAmount.value = grandTotal.value - receivedAmount.value;
  // }
  //
  // void resetForm() {
  //   isEditMode.value = false;
  //   editSrNo.value = "";
  //   selectedItem.value = "";
  //   selectedBrand.value = "";
  //   quantityController.clear();
  //   rateController.clear();
  //   discController.clear();
  //   amountController.clear();
  //   discountSign.value = "";
  //   remarksController.clear();
  //   selectedFile1 = null;
  //   image1.value = "";
  //   selectedFile = null;
  //   image.value = "";
  //
  //   // Do NOT clear summary fields
  //   // serviceChargeController.clear(); → keep values
  //   // discountController.clear();
  //   // roundOffController.clear();
  //   // receivedAmountController.clear();
  // }
  void resetForm() {
    itemChargeList.clear();
    totalAmount.value = 0;
    remainingAmount.value = 0;
    receivedAmountController.clear();
    remarksController.clear();
  }

  void addOrUpdateItem() {
    if (blockController.text.isEmpty || descriptionController.text.isEmpty || amountController.text.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    double amt = double.tryParse(amountController.text) ?? 0;

    if (isEditMode.value && editIndex != null) {
      itemChargeList[editIndex!] = ServiceAssignItem(
        srNo: editIndex! + 1,
        blockName: blockController.text,
        description: descriptionController.text,
        amount: amt,
      );
      isEditMode.value = false;
      editIndex = null;
    } else {
      itemChargeList.add(
        ServiceAssignItem(
          srNo: itemChargeList.length + 1,
          blockName: blockController.text,
          description: descriptionController.text,
          amount: amt,
        ),
      );
    }

    clearItemFields();
    calculateTotal();
  }

  // ================= EDIT =================
  void editItem(int index) {
    final item = itemChargeList[index];
    blockController.text = item.blockName;
    descriptionController.text = item.description;
    amountController.text = item.amount.toStringAsFixed(2);

    editIndex = index;
    isEditMode.value = true;
  }

  // ================= DELETE =================
  void deleteItem(int index) {
    itemChargeList.removeAt(index);

    for (int i = 0; i < itemChargeList.length; i++) {
      itemChargeList[i].srNo = i + 1;
    }

    calculateTotal();
  }

  void clearItemFields() {
    blockController.clear();
    descriptionController.clear();
    amountController.text="0.00";
  }

  // void calculateTotal() {
  //   totalAmount.value = itemChargeList.fold(0.0, (sum, e) => sum + e.amount);
  //   double received = double.tryParse(receivedAmountController.text) ?? 0;
  //   remainingAmount.value = totalAmount.value - received;
  // }
  void calculateTotal() {
    totalAmount.value =
        itemChargeList.fold(0.0, (sum, e) => sum + e.amount);

    calculateSummary();
  }
  // void calculateSummary() {
  //   double received = double.tryParse(receivedAmountController.text) ?? 0.0;
  //   remainingAmount.value = totalAmount.value - received;
  //   if (remainingAmount.value < 0) remainingAmount.value = 0;
  // }
  void calculateSummary() {
    double received =
        double.tryParse(receivedAmountController.text) ?? 0.0;

    remainingAmount.value = totalAmount.value - received;

    if (remainingAmount.value < 0) {
      remainingAmount.value = 0.0;
    }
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
    totalLiftsController.dispose();
    doneLiftController.dispose();
    remainingLiftController.dispose();
    super.onClose();
  }


  void addSolveCall(
      ServiceSolveAddModel addSolveModel,
      String from,
      ) {
    isLoading5(true);

    addSolveModelObs = APICall().addServiceSolveResponse(
      addSolveModel.serviceId!,
      addSolveModel.userId!,
      addSolveModel.solveDate!,
      addSolveModel.remarks!,
      addSolveModel.total!,
      addSolveModel.doneLift!,
      addSolveModel.remainingLift!,
      // addSolveModel.serviceCharges!,
      // addSolveModel.generalDiscount!,
      // addSolveModel.roundOf!,
      // addSolveModel.roundOfAmt!,
      // addSolveModel.grandTotal!,
      addSolveModel.receivedAmt!,
      addSolveModel.remainingAmt!,
      addSolveModel.serviceAssignDetailsJson,
    );

    addSolveModelObs.then((value) async {
      addSolve.add(value);
      isLoading5(false);
      update();

      if (value.status == 200) {
        String ServiceId = value.data![0].serviceId.toString();
        String ContactNo = "91${currentContactNo.value}";

        // ✅ SEND SMS HERE (THIS IS THE PLACE)
        // await SmsService.sendSolvedSms(
        //   mobile: currentContactNo.value,
        //   complainNo: currentComplainNo.value,
        // );
        print("testing send solve");
        print("testing send solve currentComplainNo${ContactNo}");


        /// ✅ UPLOAD SOLVE IMAGE
        if (addSolveModel.SelectFile != null) {
          addSolveImageCall(
            addSolveModel.SelectFile, // ✅ CORRECT
            ServiceId,
          );
        }
        print("addSolveModel.SelectFile-->${addSolveModel.SelectFile}");

        /// ✅ UPLOAD SIGN IMAGE
        if (addSolveModel.SelectFile1 != null) {
          addSignSolveImageCall(
            addSolveModel.SelectFile1,
            ServiceId,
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

        Get.offAll(ServiceListScreen());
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

  String generateOtp() {
    return (100000 + Random().nextInt(900000)).toString();
  }


  void showOtpDialog() {
    TextEditingController otpCtrl = TextEditingController();

    startOtpTimer(); // 🔥 MUST CALL HERE EVERY TIME

    Get.defaultDialog(
      barrierDismissible: false,
      title: "Verify OTP",
      content: Obx(() => Column(
        children: [
          TextField(
            controller: otpCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(hintText: "Enter OTP"),
          ),
          SizedBox(height: 10),
          Text(
            "Time left: ${otpSeconds.value} sec",
            style: TextStyle(color: Colors.red),
          ),
          Card(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  currentContactNo.value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Card(
                  child: IconButton(
                    icon: Icon(Icons.call, color: Colors.green),
                    onPressed: () {
                      launchUrl(
                        Uri.parse("tel:${ currentContactNo.value}"),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],

      ),
      ),
      textConfirm: "Confirm",
      onConfirm: () {
        if (otpCtrl.text != generatedOtp) {
          Get.snackbar(
            "Error",
            "Invalid OTP",
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }

        otpTimer?.cancel();
        Get.back();


        addSolveCall(pendingSolveModel!, pendingFrom);
      },

    );
  }

  void startOtpTimer() {
    otpTimer?.cancel();
    otpSeconds.value = 120;

    otpTimer?.cancel();
    otpTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      otpSeconds.value--;

      if (otpSeconds.value <= 0) {
        timer.cancel();
        Get.back(); // close OTP dialog
        showResendOtpDialog(); // 🔥 AUTO OPEN
      }
    });
  }
  Future<void> sendOtpAndVerify(
      ServiceSolveAddModel model,
      String from,
      ) async {
    pendingSolveModel = model;
    pendingFrom = from;

    generatedOtp = generateOtp(); // ✅ ALWAYS GENERATE NEW
    otpTime = DateTime.now();     // ✅ RESET TIMER

    // await SmsService.sendServiceCompletionOtpSms(
    //   mobile: currentContactNo.value,
    //   otp: generatedOtp!,
    // );

    showOtpDialog();
  }

  void showResendOtpDialog() {
    TextEditingController mobCtrl = TextEditingController();

    Get.defaultDialog(
      barrierDismissible: false,
      title: "OTP Expired",
      content: Column(
        children: [
          Text("Resend OTP"),
          SizedBox(height: 10),

          /// SAME NUMBER
          ElevatedButton(
            onPressed: () async {
              generatedOtp = generateOtp();
              print("Resend on Same Number generatedOtp -->${generatedOtp}");

              // await SmsService.sendServiceCompletionOtpSms(
              //   mobile: currentContactNo.value, // same number
              //   otp: generatedOtp,
              // );

              Get.back();
              showOtpDialog();
            },
            child: Text("Resend on Same Number"),
          ),

          SizedBox(height: 10),
          Text("OR"),
          SizedBox(height: 10),

          /// ALTERNATE NUMBER
          TextField(
            controller: mobCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(hintText: "Alternate Mobile No"),
          ),
        ],
      ),
      textConfirm: "Send OTP",
      onConfirm: () async {
        if (mobCtrl.text.isEmpty) {
          Get.snackbar("Error", "Enter mobile number");
          return;
        }

        otpMobile = mobCtrl.text; // 🔥 update mobile
        generatedOtp = generateOtp();
        print("mobile number generatedOtp${generatedOtp}");

        // await SmsService.sendServiceCompletionOtpSms(
        //   mobile: otpMobile,
        //   otp: generatedOtp,
        // );

        Get.back();
        showOtpDialog();
      },
    );
  }


  void submitSolveWithOtp(ServiceSolveAddModel model, String from) async {
    pendingSolveModel = model;
    pendingFrom = from;

    generatedOtp = generateOtp();
    otpTime = DateTime.now();

    // await SmsService.sendServiceCompletionOtpSms(
    //   mobile: currentContactNo.value,
    //   otp: generatedOtp,
    // );

    showOtpDialog();
  }



  viewSolveDataCall(String serviceId) async {
    isLoading4(true);

    getSolveByID.clear();
    itemChargeList.clear(); // IMPORTANT

    try {
      final value = await APICall().viewServiceSolveByIDResponse(serviceId);

      if (value.data != null && value.data!.isNotEmpty) {
        final d = value.data!.first;

        // ---------- MAIN DATA ----------
        solveDateController.text = d.solveDate ?? "";
        remarksController.text = d.remarks ?? "";
        doneLiftController.text = d.doneLift.toString();
        remainingLiftController.text = d.remainingLift.toString();


        receivedAmountController.text = (d.receivedAmt ?? 0).toStringAsFixed(2);

        image.value = d.masterImage ?? "";
        image1.value = d.masterSignature ?? "";

        // ---------- CHILD ITEMS ----------
        if (d.solveChilds != null && d.solveChilds!.isNotEmpty) {
          for (int i = 0; i < d.solveChilds!.length; i++) {
            final child = d.solveChilds![i];

            itemChargeList.add(
              ServiceAssignItem(
                srNo: child.srNo ?? (i + 1),
                blockName: child.serviceBlock ?? "",
                description: child.serviceDescription ?? "",
                amount: child.amount ?? 0.0,
              ),
            );
          }
        }

        // ---------- TOTAL CALC ----------
        calculateTotal();
      }
    } catch (e) {
      print("Error loading solve data: $e");
    }

    isLoading4(false);
    update();
  }

  void addSolveImageCall(File? data, String? id) {
    isLoading(true);
    addServiceImageObs = APICall().addServiceImageResponse(data, id);
    addServiceImageObs.then((value) {
      addServiceImage.clear();
      addServiceImage.add(value);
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

        Get.off(ServiceListScreen());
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
    addSignServiceImageObs = APICall().addServiceSignImageResponse(data, id);
    addSignServiceImageObs.then((value) {
      addSignServiceImage.clear();
      addSignServiceImage.add(value);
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
        Get.off(ServiceListScreen());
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