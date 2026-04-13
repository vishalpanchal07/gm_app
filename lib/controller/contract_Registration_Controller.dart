// import 'package:elemac/model/add_serialnos_model.dart';
// import 'package:elemac/model/contract_Child_Model.dart';
// import 'package:elemac/model/getAllContractRegistration_Model.dart';
// import 'package:elemac/model/getAllTermsAndCond_Model.dart';
// import 'package:elemac/model/getContractByID_Model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
//
// import '../api/api_call.dart';
// import '../common/app_colors.dart';
// import '../common/app_string.dart';
// import '../model/add_Contract_Model.dart';
// import '../model/deleteContract_Model.dart';
// import '../model/getTermsAndCondByID_Model.dart';
// import '../model/get_SerialNos_Model.dart';
// import '../model/trem_Condition_Child_Model.dart';
// import '../ui/contract/contract_RegistrationList.dart';
// import 'complain_Controller.dart';
//
// class ContractRegistrationController extends GetxController {
//   TextEditingController contractNoController = TextEditingController();
//   TextEditingController contractDateController = TextEditingController();
//   TextEditingController purchaseDateController = TextEditingController();
//   TextEditingController addressController = TextEditingController();
//   TextEditingController companyNameController = TextEditingController();
//   TextEditingController contactNoController = TextEditingController();
//   TextEditingController contactPersonController = TextEditingController();
//   TextEditingController licenceEndDateController = TextEditingController();
//   TextEditingController contractStartDateController = TextEditingController();
//   TextEditingController contractEndDateController = TextEditingController();
//   TextEditingController amountController = TextEditingController();
//   TextEditingController rateController = TextEditingController();
//   TextEditingController qtyController = TextEditingController();
//   TextEditingController blockController = TextEditingController();
//   TextEditingController assignDateController = TextEditingController();
//   TextEditingController descriptionController = TextEditingController();
//   TextEditingController remarksChargesController = TextEditingController();
//   TextEditingController aMCTypeController = TextEditingController();
//   TextEditingController totalBlocksController = TextEditingController();
//   TextEditingController paymentTermsController = TextEditingController();
//   TextEditingController bGroupNoController = TextEditingController();
//   TextEditingController bParameterNameController = TextEditingController();
//   TextEditingController bParameterValueController = TextEditingController();
//   TextEditingController bPriceTermsAndCondIDController =
//       TextEditingController();
//   TextEditingController bTermsAndCondTitleController = TextEditingController();
//   TextEditingController reContractNoController = TextEditingController();
//   ComplainController complainController = Get.put(ComplainController());
//
//   RxList<TextEditingController> serialNoControllers = <TextEditingController>[].obs;
//   RxList<TextEditingController> startDateControllers = <TextEditingController>[].obs;
//   RxList<TextEditingController> endDateControllers = <TextEditingController>[].obs;
//   final ScrollController serialScrollController = ScrollController();
//
//   // Dropdown / Selection
//   var selectedItem = "".obs;
//   var selectedItemID = "".obs;
//   RxList<AddContractModel> addContract = <AddContractModel>[].obs;
//   late Future<AddContractModel> addContractObs;
//   RxList<GetContractByIDModel> getContractByID = <GetContractByIDModel>[].obs;
//   late Future<GetContractByIDModel> getContractByIDObs;
//   RxList<GetAllContractRegistrationModel> getAllContractRegistrationList =
//       <GetAllContractRegistrationModel>[].obs;
//   late Future<GetAllContractRegistrationModel> getAllContractRegistrationObs;
//   RxList<DeleteContractModel> deleteContract = <DeleteContractModel>[].obs;
//   late Future<DeleteContractModel> deleteContractObs;
//
//   RxList<ContractChildModel> contractChild = <ContractChildModel>[].obs;
//   var contractChildSavedList = <Map<String, dynamic>>[].obs;
//   RxList<TermsAndCondChildModel> termsAndCondChildList =
//       <TermsAndCondChildModel>[].obs;
//   var TermsAndCondChildSavedList = <Map<String, dynamic>>[].obs;
//
//   RxList<GetTermsAndCondByIDModel> getTermsAndCondByID =
//       <GetTermsAndCondByIDModel>[].obs;
//   late Future<GetTermsAndCondByIDModel> getTermsAndCondByIDObs;
//
//   RxList<GetAllTermsAndCondModel> getAllTermsAndCondList =
//       <GetAllTermsAndCondModel>[].obs;
//   late Future<GetAllTermsAndCondModel> getAllTermsAndCondObs;
//
//   RxList<AddSerialNosModel> addSerialNos = <AddSerialNosModel>[].obs;
//   late Future<AddSerialNosModel> addSerialNosObs;
//
//   RxList<GetSerialData> getSerialNos = <GetSerialData>[].obs;
//   //RxList<GetSerialNosModel> getSerialNos = <GetSerialNosModel>[].obs;
//   late Future<GetSerialNosModel> getSerialNosObs;
//
//
//
//   RxBool isLoading = false.obs;
//   RxBool isLoading1 = false.obs;
//   RxBool isLoading2 = false.obs;
//   RxBool isLoading3 = false.obs;
//   RxBool isLoading4 = false.obs;
//   RxBool isLoading5 = false.obs;
//   RxBool isLoading6 = false.obs;
//   RxBool isLoading7 = false.obs;
//   RxBool isLoading8 = false.obs;
//   RxBool isLoading9 = false.obs;
//   RxBool isLoading10 = false.obs;
//   RxBool isLoading11 = false.obs;
//   RxBool isLoading12 = false.obs;
//   RxBool isLoading13 = false.obs;
//
//   RxString selectedCompany = "Select Company".obs;
//   // String? selectedCompanyID = "";
//   var selectedCompanyID = "".obs;
//
//   // RxString selectedItem = "Select Item".obs;
//   // String? selectedItemID = "";
//   RxString selectedConditionId = ''.obs;
//   RxString selectedComplainType = "Select ComplainType".obs;
//   String? selectedComplainTypeID = "";
//
//   RxString selectedContactNo = "Select ContactNo".obs;
//   String? selectedContactNoID = "";
//   // RxList<ContractChildModel> contractChild = <ContractChildModel>[].obs;
//   // RxList<Map<String, dynamic>> contractChildSavedList = <Map<String, dynamic>>[].obs;
//   final List<String> periodList = ["6 Months", "1 Year"];
//   String periodId = "";
//   RxString selectedPeriod = "Select".obs;
//
//   final Map<String, String> periodModeMap = {"6 Months": "1", "1 Year": "2"};
//   // Map to convert period number to dropdown label
//   // Map to convert period number to dropdown label
//   final Map<int, String> periodIdToNameMap = {1: "6 Months", 2: "1 Year"};
//
//   // Map to get period ID from label (for saving back)
//   final Map<String, int> periodNameToIdMap = {"6 Months": 1, "1 Year": 2};
//
//   RxDouble totalAmount = 0.0.obs;
//   RxDouble cgstTotal = 0.0.obs;
//   RxDouble sgstTotal = 0.0.obs;
//   RxDouble igstTotal = 0.0.obs;
//   RxDouble grandTotal = 0.0.obs;
//   var showForm = false.obs;
//   RxBool isEditMode1 = false.obs;
//   RxBool isEditMode2 = false.obs;
//
//   RxString editingSrNo1 = ''.obs;
//   RxString editingSrNo2 = ''.obs;
//   final double gstPercent = 18.0; // 9% CGST + 9% SGST
//
//   // Edit mode
//   var isEditMode = false.obs;
//   String editingSrNo = "";
//
//   var itemID;
//   var contractID;
//   var contractChildID;
//   var contractPrefixChildId;
//   RxList<int> contractChildIds = <int>[].obs;           // ← all child IDs
//   RxInt selectedContractChildId = 0.obs;
//   RxList<int> itemIds = <int>[].obs;           // ← all child IDs
//   RxInt selectedItemChildId = 0.obs;
//   List<int> contractPrefixChildIds = [];
//
//   // ← currently viewed/edited child
//   void initSerialControllers(int qty) {
//     serialNoControllers.clear();
//     startDateControllers.clear();
//     endDateControllers.clear();
//     contractPrefixChildIds.clear();
//     for (int i = 0; i < qty; i++) {
//       serialNoControllers.add(TextEditingController());
//       startDateControllers.add(TextEditingController());
//       endDateControllers.add(TextEditingController());
//
//       contractPrefixChildIds.add(0);
//     }
//   }
//
//
//
//   Future<void> selectDate(
//     BuildContext context,
//     TextEditingController controller,
//   ) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//
//     if (pickedDate != null) {
//       controller.text =
//           "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//     }
//   }
//
//   // void calculateEndDatesFromPeriod() {
//   //   if (contractStartDateController.text.isEmpty) return;
//   //   if (selectedPeriod.value == "Select") return;
//   //
//   //   final startDate = DateFormat(
//   //     "dd/MM/yyyy",
//   //   ).parse(contractStartDateController.text);
//   //
//   //   DateTime endDate;
//   //
//   //   if (selectedPeriod.value == "6 Months") {
//   //     endDate = DateTime(
//   //       startDate.year,
//   //       startDate.month + 6,
//   //       startDate.day,
//   //     ).subtract(const Duration(days: 1));
//   //   } else if (selectedPeriod.value == "1 Year") {
//   //     endDate = DateTime(
//   //       startDate.year + 1,
//   //       startDate.month,
//   //       startDate.day,
//   //     ).subtract(const Duration(days: 1));
//   //   } else {
//   //     return;
//   //   }
//   //
//   //   final formatted = DateFormat("dd/MM/yyyy").format(endDate);
//   //
//   //   contractEndDateController.text = formatted;
//   //   // licenceEndDateController.text = formatted;
//   // }
//   void calculateEndDatesFromPeriod() {
//     if (contractStartDateController.text.isEmpty) return;
//     if (selectedPeriod.value == "Select") return;
//
//     String startDateStr = contractStartDateController.text.trim();
//
//     DateTime startDate;
//
//     /// Handle both formats
//     if (startDateStr.contains("/")) {
//       startDate = DateFormat("dd/MM/yyyy").parse(startDateStr);
//     } else if (startDateStr.contains("-")) {
//       startDate = DateFormat("dd-MM-yyyy").parse(startDateStr);
//     } else {
//       return;
//     }
//
//     DateTime endDate;
//
//     if (selectedPeriod.value == "6 Months") {
//       endDate = DateTime(
//         startDate.year,
//         startDate.month + 6,
//         startDate.day,
//       ).subtract(const Duration(days: 1));
//     } else if (selectedPeriod.value == "1 Year") {
//       endDate = DateTime(
//         startDate.year + 1,
//         startDate.month,
//         startDate.day,
//       ).subtract(const Duration(days: 1));
//     } else {
//       return;
//     }
//
//     final formatted = DateFormat("dd/MM/yyyy").format(endDate);
//
//     contractEndDateController.text = formatted;
//   }
//   Map<String, double> calculateRow(String qty, String rate) {
//     double q = double.tryParse(qty) ?? 0.0;
//     double r = double.tryParse(rate) ?? 0.0;
//     double amount = q * r;
//     double cgst = amount * (gstPercent / 2) / 100;
//     double sgst = amount * (gstPercent / 2) / 100;
//     double igst = 0.0;
//     double net = amount + cgst + sgst + igst;
//     return {
//       "amount": amount,
//       "cgst": cgst,
//       "sgst": sgst,
//       "igst": igst,
//       "net": net,
//     };
//   }
//
//   void addOrUpdateChild() {
//     final calc = calculateRow(qtyController.text, rateController.text);
//
//     if (isEditMode.value) {
//       // Update existing
//       int index = contractChild.indexWhere((e) => e.srNo == editingSrNo);
//       if (index == -1) return;
//
//       contractChild[index] = ContractChildModel(
//         srNo: editingSrNo,
//         itemID: selectedItemID.value,
//         itemName: selectedItem.value,
//         description: descriptionController.text,
//         block: blockController.text,
//         qty: qtyController.text,
//         rate: rateController.text,
//         amount: calc["amount"]!.toStringAsFixed(2),
//         contractStartDate: contractStartDateController.text,
//         contractEndDate: contractEndDateController.text,
//         // licenceEndDate: licenceEndDateController.text,
//         taxID: "1",
//         cTaxamt: calc["cgst"]!.toStringAsFixed(2),
//         sTaxamt: calc["sgst"]!.toStringAsFixed(2),
//         iTaxamt: calc["igst"]!.toStringAsFixed(2),
//         netamt: calc["net"]!.toStringAsFixed(2),
//         Period: selectedPeriod.value,
//       );
//
//       contractChildSavedList[index] = {
//         "srNo": int.parse(editingSrNo),
//         "itemID": selectedItemID.value,
//         "itemName": selectedItem.value,
//         "description": descriptionController.text,
//         "block": blockController.text,
//         "qty": qtyController.text,
//         "rate": rateController.text,
//         "amount": calc["amount"],
//         "contractStartDate": contractStartDateController.text,
//         "contractEndDate": contractEndDateController.text,
//         // "licenceEndDate": licenceEndDateController.text,
//         "taxID": 1,
//         "cTaxamt": calc["cgst"],
//         "sTaxamt": calc["sgst"],
//         "iTaxamt": calc["igst"],
//         "netamt": calc["net"],
//         "period": periodId, //  ADD
//       };
//
// print("contractChildSavedList: $contractChildSavedList");
//       // GetStorage().write('itemID',  selectedItemID.value,);
//       // itemID = selectedItemID.value;
//
//
//     } else {
//       // Add new
//       int srNo = contractChild.length + 1;
//
//       final model = ContractChildModel(
//         srNo: srNo.toString(),
//         itemID: selectedItemID.value,
//         itemName: selectedItem.value,
//         description: descriptionController.text,
//         block: blockController.text,
//         qty: qtyController.text,
//         rate: rateController.text,
//         amount: calc["amount"]!.toStringAsFixed(2),
//         contractStartDate: contractStartDateController.text,
//         contractEndDate: contractEndDateController.text,
//         // licenceEndDate: licenceEndDateController.text,
//         taxID: "1",
//         cTaxamt: calc["cgst"]!.toStringAsFixed(2),
//         sTaxamt: calc["sgst"]!.toStringAsFixed(2),
//         iTaxamt: calc["igst"]!.toStringAsFixed(2),
//         netamt: calc["net"]!.toStringAsFixed(2),
//         Period: selectedPeriod.value, //  ADD THIS
//       );
//
//       contractChild.add(model);
//       contractChildSavedList.add({
//         "srNo": srNo,
//         "itemID": selectedItemID.value,
//         "itemName": selectedItem.value,
//         "description": descriptionController.text,
//         "block": blockController.text,
//         "qty": qtyController.text,
//         "rate": rateController.text,
//         "amount": calc["amount"],
//         "contractStartDate": contractStartDateController.text,
//         "contractEndDate": contractEndDateController.text,
//         // "licenceEndDate": licenceEndDateController.text,
//         "taxID": 1,
//         "cTaxamt": calc["cgst"],
//         "sTaxamt": calc["sgst"],
//         "iTaxamt": calc["igst"],
//         "netamt": calc["net"],
//         "period": periodId, //  ADD THIS
//       });
//     }
//
//     calculateTotals();
//     clearChildForm();
//   }
//
//   void startEdit(String srNo) {
//     int index = contractChild.indexWhere((e) => e.srNo == srNo);
//     if (index == -1) return;
//
//     var item = contractChild[index];
//     print("item: $item");
//
//
//     selectedItem.value = item.itemName ?? "";
//     selectedItemID.value = item.itemID ?? "";
//     descriptionController.text = item.description ?? "";
//     blockController.text = item.block ?? "";
//     qtyController.text = item.qty ?? "";
//     rateController.text = item.rate ?? "";
//     amountController.text = item.amount ?? "";
//     contractStartDateController.text = item.contractStartDate ?? "";
//     contractEndDateController.text = item.contractEndDate ?? "";
//     // licenceEndDateController.text = item.licenceEndDate ?? "";
//     selectedPeriod.value = item.Period ?? "Select";
//    // periodId = periodIdToNameMap[selectedPeriod.value] ?? "";
//     periodId = (periodNameToIdMap[selectedPeriod.value] ?? 0).toString();
//     isEditMode.value = true;
//     editingSrNo = srNo;
//
//     print(" selectedPeriod.value: ${selectedPeriod.value}");
//     print(" periodId: ${periodId}");
//   }
//
//   void deleteChild(String srNo) {
//     int index = contractChild.indexWhere((e) => e.srNo == srNo);
//     if (index == -1) return;
//
//     contractChild.removeAt(index);
//     contractChildSavedList.removeAt(index);
//
//     // Re-number
//     for (int i = 0; i < contractChild.length; i++) {
//       contractChild[i].srNo = (i + 1).toString();
//       contractChildSavedList[i]["srNo"] = i + 1;
//     }
//
//     calculateTotals();
//   }
//
//   void clearChildForm() {
//     selectedItem.value = "";
//     selectedItemID.value = "";
//     descriptionController.clear();
//     blockController.clear();
//     qtyController.clear();
//     rateController.clear();
//     amountController.clear();
//     contractStartDateController.clear();
//     contractEndDateController.clear();
//     licenceEndDateController.clear();
//     isEditMode.value = false;
//     editingSrNo = "";
//     selectedPeriod.value = "Select"; //  RESET PERIOD
//     periodId = "";
//   }
//
//   void calculateTotals() {
//     double total = 0, cgst = 0, sgst = 0, igst = 0, net = 0;
//     for (var e in contractChild) {
//       total += double.tryParse(e.amount ?? "0") ?? 0;
//       cgst += double.tryParse(e.cTaxamt ?? "0") ?? 0;
//       sgst += double.tryParse(e.sTaxamt ?? "0") ?? 0;
//       igst += double.tryParse(e.iTaxamt ?? "0") ?? 0;
//       net += double.tryParse(e.netamt ?? "0") ?? 0;
//     }
//     totalAmount.value = total;
//     cgstTotal.value = cgst;
//     sgstTotal.value = sgst;
//     igstTotal.value = igst;
//     grandTotal.value = net;
//   }
//
//   // Optional: Auto-update amount when qty or rate changes
//   void updateAmount() {
//     final calc = calculateRow(qtyController.text, rateController.text);
//     amountController.text = calc["amount"]!.toStringAsFixed(2);
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     qtyController.addListener(updateAmount);
//     rateController.addListener(updateAmount);
//   }
//
//   bool validateChildForm() {
//     if (selectedItemID.value.isEmpty) {
//       Get.snackbar(
//         "Validation Error",
//         "Please select an Item",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//
//     if (qtyController.text.isEmpty ||
//         double.tryParse(qtyController.text) == null) {
//       Get.snackbar(
//         "Validation Error",
//         "Please enter valid Quantity",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//
//     if (rateController.text.isEmpty ||
//         double.tryParse(rateController.text) == null) {
//       Get.snackbar(
//         "Validation Error",
//         "Please enter valid Rate",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//
//     if (contractStartDateController.text.isEmpty) {
//       Get.snackbar(
//         "Validation Error",
//         "Please select Contract Start Date",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//
//     if (contractEndDateController.text.isEmpty) {
//       Get.snackbar(
//         "Validation Error",
//         "Please select Contract End Date",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     }
//     // if (licenceEndDateController.text.isEmpty) {
//     //   Get.snackbar(
//     //     "Validation Error",
//     //     "Please select Licence End Date",
//     //     backgroundColor: Colors.red,
//     //     colorText: Colors.white,
//     //   );
//     //   return false;
//     // }
//     return true;
//   }
//
//   void updateCPriceTermsAndCondChild(
//     String cGroupNo,
//     String cParameterName,
//     String cParameterValue,
//     String cPriceTermsAndCondID,
//     String cSrNo,
//   ) {
//     final index = termsAndCondChildList.indexWhere(
//       (item) => item.cSrNo == cSrNo,
//     );
//
//     if (index != -1) {
//       termsAndCondChildList[index] = TermsAndCondChildModel(
//         cSrNo: cSrNo,
//         cGroupNo: cGroupNo,
//         cParameterName: cParameterName,
//         cParameterValue: cParameterValue,
//         cPriceTermsAndCondID: cPriceTermsAndCondID,
//       );
//
//       TermsAndCondChildSavedList[index] = {
//         'cSrNo': cSrNo,
//         'cGroupNo': cGroupNo,
//         'cParameterName': cParameterName,
//         'cParameterValue': cParameterValue,
//         'cPriceTermsAndCondID': cPriceTermsAndCondID,
//       };
//
//       termsAndCondChildList.refresh();
//     }
//   }
//
//   void addCPriceTermsAndCondChild(
//     String cGroupNo,
//     String cParameterName,
//     String cParameterValue,
//     String cPriceTermsAndCondID,
//   ) {
//     String newSrNo = (termsAndCondChildList.length + 1).toString();
//
//     termsAndCondChildList.add(
//       TermsAndCondChildModel(
//         cSrNo: newSrNo,
//         cGroupNo: cGroupNo,
//         cParameterName: cParameterName,
//         cParameterValue: cParameterValue,
//         cPriceTermsAndCondID: cPriceTermsAndCondID,
//       ),
//     );
//
//     TermsAndCondChildSavedList.add({
//       'cSrNo': newSrNo,
//       'cGroupNo': cGroupNo,
//       'cParameterName': cParameterName,
//       'cParameterValue': cParameterValue,
//       'cPriceTermsAndCondID': cPriceTermsAndCondID,
//     });
//
//     update();
//   }
//
//   void removeCPriceTermsAndCondChild(String cSrNo) {
//     termsAndCondChildList.removeWhere((child) => child.cSrNo == cSrNo);
//
//     TermsAndCondChildSavedList.removeWhere((child) => child['cSrNo'] == cSrNo);
//
//     /// Re-arrange SrNo
//     for (int i = 0; i < termsAndCondChildList.length; i++) {
//       termsAndCondChildList[i].cSrNo = (i + 1).toString();
//       TermsAndCondChildSavedList[i]['cSrNo'] = (i + 1).toString();
//     }
//
//     update();
//   }
//
//   // void viewContractCall(String ContractId) async {
//   //   isLoading2(true);
//   //   update();
//   //
//   //   try {
//   //     final response = await APICall().viewContractByIDResponse(ContractId);
//   //
//   //     if (response.succeeded == true &&
//   //         response.data != null &&
//   //         response.data!.isNotEmpty) {
//   //       final data = response.data!.first;
//   //
//   //       // === Main Contract Fields ===
//   //       // GetStorage().write('contractId', data.contractId,);
//   //       contractID = data.contractId;
//   //       itemID = data.getContractChilds![0].itemID;
//   //      // contractChildID = data.getContractChilds![0].contractChildId;
//   //      //  for (int i = 0; i < data.getContractChilds!.length; i++) {
//   //      //    var child = data.getContractChilds![i];
//   //      //    contractChildID = child.contractChildId;
//   //      //  }
//   //
//   //       contractDateController.text = data.contractDate ?? '';
//   //       purchaseDateController.text = data.purchaseDate ?? '';
//   //       contactPersonController.text = data.cp1 ?? '';
//   //       contractNoController.text = data.contractNo.toString();
//   //       addressController.text = data.address ?? '';
//   //       aMCTypeController.text = data.amcType ?? '';
//   //       // totalBlocksController.text = data.totalBlocks?.toString() ?? '';
//   //       paymentTermsController.text = data.paymentTerms ?? '';
//   //       remarksChargesController.text = data.remarks ?? '';
//   //
//   //       // Company
//   //       selectedCompanyID.value = data.comId?.toString() ?? '';
//   //       selectedCompany.value = data.companyName ?? 'Select Company';
//   //       complainController.contactNoController.text = data.cn ?? '';
//   //       complainController.contactPersonController.text = data.cp1 ?? '';
//   //       complainController.addressController.text = data.address ?? '';
//   //
//   //       // T&C Title & ID
//   //       bPriceTermsAndCondIDController.text =
//   //           data.priceTermsAndCondID?.toString() ?? '';
//   //       bTermsAndCondTitleController.text = data.ptcTitalNm ?? '';
//   //
//   //       contractPrefixChildId = data.getContractSerialNo![0].contractPrefixChildId;
//   //
//   //       // === Clear previous child data ===
//   //       contractChild.clear();
//   //       contractChildSavedList.clear();
//   //       termsAndCondChildList.clear();
//   //       TermsAndCondChildSavedList.clear();
//   //
//   //       // === Load Contract Items (Child) ===
//   //       if (data.getContractChilds != null &&
//   //           data.getContractChilds!.isNotEmpty) {
//   //         for (int i = 0; i < data.getContractChilds!.length; i++) {
//   //           var child = data.getContractChilds![i];
//   //
//   //           // Store ALL child IDs
//   //           for (var child in data.getContractChilds!) {
//   //             if (child.contractChildId != null) {
//   //               contractChildIds.add(child.contractChildId!);
//   //             }
//   //           }
//   //
//   //           // Default: select first child (most common pattern)
//   //           if (contractChildIds.isNotEmpty) {
//   //             selectedContractChildId.value = contractChildIds.first;
//   //             // You can also set itemID here if needed for the selected one
//   //             // itemID = data.getContractChilds![0].itemID;
//   //           }
//   //
//   //           String srNo = (i + 1).toString();
//   //           final periodName = periodIdToNameMap[child.period ?? 0] ?? "Select";
//   //           // UI Model
//   //           contractChild.add(
//   //             ContractChildModel(
//   //               srNo: srNo,
//   //               itemID: child.itemID?.toString() ?? '',
//   //               itemName: child.itemName ?? '',
//   //               description: child.description ?? '',
//   //               block: child.block ?? '',
//   //               qty: child.qty?.toString() ?? '',
//   //               rate: child.rate?.toString() ?? '',
//   //               amount: child.amount?.toStringAsFixed(2) ?? '0.00',
//   //               contractStartDate: child.contractStartDate ?? '',
//   //               contractEndDate: child.contractEndDate ?? '',
//   //               licenceEndDate: child.licenceEndDate ?? '',
//   //               taxID: child.taxID?.toString() ?? '1',
//   //               cTaxamt: child.cTaxamt?.toStringAsFixed(2) ?? '0.00',
//   //               sTaxamt: child.sTaxamt?.toStringAsFixed(2) ?? '0.00',
//   //               iTaxamt: child.iTaxamt?.toStringAsFixed(2) ?? '0.00',
//   //               netamt: child.netamt?.toStringAsFixed(2) ?? '0.00',
//   //               Period: periodName, // 🔥 SET HERE
//   //             ),
//   //           );
//   //
//   //           // Saved List for API
//   //           contractChildSavedList.add({
//   //             "srNo": i + 1,
//   //             "itemID": child.itemID ?? 0,
//   //             "itemName": child.itemName ?? '',
//   //             "description": child.description ?? '',
//   //             "block": child.block ?? '',
//   //             "qty": child.qty ?? 0.0,
//   //             "rate": child.rate ?? 0.0,
//   //             "amount": child.amount ?? 0.0,
//   //             "contractStartDate": child.contractStartDate ?? '',
//   //             "contractEndDate": child.contractEndDate ?? '',
//   //             "licenceEndDate": child.licenceEndDate ?? '',
//   //             "taxID": child.taxID ?? 1,
//   //             "cTaxamt": child.cTaxamt ?? 0.0,
//   //             "sTaxamt": child.sTaxamt ?? 0.0,
//   //             "iTaxamt": child.iTaxamt ?? 0.0,
//   //             "netamt": child.netamt ?? 0.0,
//   //             "Period": child.period, //  SET HERE
//   //           });
//   //         }
//   //       }
//   //
//   //       // === Load Terms & Conditions Child Data ===
//   //       if (data.getCPriceTermsAndCond != null &&
//   //           data.getCPriceTermsAndCond!.isNotEmpty) {
//   //         int srNo = 1;
//   //         for (var item in data.getCPriceTermsAndCond!) {
//   //           String srNoStr = srNo.toString();
//   //
//   //           termsAndCondChildList.add(
//   //             TermsAndCondChildModel(
//   //               cSrNo: srNoStr,
//   //               cGroupNo: item.cGroupNo?.toString() ?? '',
//   //               cParameterName: item.cParameterName ?? '',
//   //               cParameterValue: item.cParameterValue ?? '',
//   //               cPriceTermsAndCondID:
//   //                   item.cPriceTermsAndCondID?.toString() ?? '',
//   //             ),
//   //           );
//   //
//   //           TermsAndCondChildSavedList.add({
//   //             'cSrNo': srNoStr,
//   //             'cGroupNo': item.cGroupNo?.toString() ?? '',
//   //             'cParameterName': item.cParameterName ?? '',
//   //             'cParameterValue': item.cParameterValue ?? '',
//   //             'cPriceTermsAndCondID':
//   //                 item.cPriceTermsAndCondID?.toString() ?? '',
//   //           });
//   //
//   //           srNo++;
//   //         }
//   //       }
//   //
//   //       // === Recalculate Totals ===
//   //       calculateTotals();
//   //
//   //       print("Contract Loaded Successfully: ${data.contractId}");
//   //       update();
//   //     } else {
//   //       Get.snackbar(
//   //         "Error",
//   //         "Contract not found",
//   //         backgroundColor: Colors.red,
//   //         colorText: Colors.white,
//   //       );
//   //     }
//   //   } catch (e) {
//   //     print("Error loading contract: $e");
//   //     // Get.snackbar(
//   //     //   "Error",
//   //     //   "Failed to load contract",
//   //     //   backgroundColor: Colors.red,
//   //     //   colorText: Colors.white,
//   //     // );
//   //   } finally {
//   //     isLoading2(false);
//   //     update();
//   //   }
//   // }
//   void viewContractCall(String contractId) async {
//     isLoading2(true);
//     update();
//
//     try {
//       final response = await APICall().viewContractByIDResponse(contractId);
//
//       if (response.succeeded != true ||
//           response.data == null ||
//           response.data!.isEmpty) {
//         Get.snackbar(
//           "Error",
//           "Contract not found or failed to load",
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//         return;
//       }
//
//       final data = response.data!.first;
//
//       // ────────────────────────────────────────────────
//       // Main Contract Fields
//       // ────────────────────────────────────────────────
//       contractID = data.contractId;
//       //itemID = data.getContractChilds![0].itemID;
//     //  contractChildID = data.getContractChilds![0].contractChildId;
//       contractDateController.text = data.contractDate ?? '';
//       purchaseDateController.text = data.purchaseDate ?? '';
//       contactPersonController.text = data.cp1 ?? '';
//       contractNoController.text = data.contractNo?.toString() ?? '';
//       reContractNoController.text = data.reContractNo?.toString() ?? "";
//       addressController.text = data.address ?? '';
//       aMCTypeController.text = data.amcType ?? '';
//       paymentTermsController.text = data.paymentTerms ?? '';
//       remarksChargesController.text = data.remarks ?? '';
//
//       // Company info
//       selectedCompanyID.value = data.comId?.toString() ?? '';
//       selectedCompany.value = data.companyName ?? 'Select Company';
//
//       complainController.contactNoController.text = data.cn ?? '';
//       complainController.contactPersonController.text = data.cp1 ?? '';
//       complainController.addressController.text = data.address ?? '';
//
//       // Terms & Conditions Title & ID
//       bPriceTermsAndCondIDController.text = data.priceTermsAndCondID?.toString() ?? '';
//       bTermsAndCondTitleController.text = data.ptcTitalNm ?? '';
//
//       // Serial/Prefix (safer handling)
//       contractPrefixChildId = 0;
//       if (data.getContractSerialNo != null && data.getContractSerialNo!.isNotEmpty) {
//         contractPrefixChildId = data.getContractSerialNo!.first.contractPrefixChildId ?? 0;
//       }
//
//       // ────────────────────────────────────────────────
//       // Clear previous child data
//       // ────────────────────────────────────────────────
//       contractChild.clear();
//       contractChildSavedList.clear();
//       contractChildIds.clear();
//       termsAndCondChildList.clear();
//       TermsAndCondChildSavedList.clear();
//
//       // ────────────────────────────────────────────────
//       // Load Contract Items (Children)
//       // ────────────────────────────────────────────────
//       if (data.getContractChilds != null && data.getContractChilds!.isNotEmpty) {
//         for (int i = 0; i < data.getContractChilds!.length; i++) {
//           final child = data.getContractChilds![i];
//
//           // Collect all child IDs (only once per child)
//           if (child.contractChildId != null) {
//             contractChildIds.add(child.contractChildId!);
//           }
//           if(child.itemID != null){
//             itemIds.add(child.itemID!);
//           }
//
//           final periodName = periodIdToNameMap[child.period ?? 0] ?? "Select";
//           print("Period Name: $periodName");
//           print("Period ID: ${child.period}");
//
//
//           // UI model
//           contractChild.add(
//             ContractChildModel(
//               srNo: (i + 1).toString(),
//               itemID: child.itemID?.toString() ?? '',
//               itemName: child.itemName ?? '',
//               description: child.description ?? '',
//               block: child.block ?? '',
//               qty: child.qty?.toString() ?? '',
//               rate: child.rate?.toString() ?? '',
//               amount: child.amount?.toStringAsFixed(2) ?? '0.00',
//               contractStartDate: child.contractStartDate ?? '',
//               contractEndDate: child.contractEndDate ?? '',
//               // licenceEndDate: child.licenceEndDate ?? '',
//               taxID: child.taxID?.toString() ?? '1',
//               cTaxamt: child.cTaxamt?.toStringAsFixed(2) ?? '0.00',
//               sTaxamt: child.sTaxamt?.toStringAsFixed(2) ?? '0.00',
//               iTaxamt: child.iTaxamt?.toStringAsFixed(2) ?? '0.00',
//               netamt: child.netamt?.toStringAsFixed(2) ?? '0.00',
//               Period: periodName,
//             ),
//           );
//
//           // API-ready saved list
//           contractChildSavedList.add({
//             "srNo": i + 1,
//             "itemID": child.itemID ?? 0,
//             "itemName": child.itemName ?? '',
//             "description": child.description ?? '',
//             "block": child.block ?? '',
//             "qty": child.qty ?? 0.0,
//             "rate": child.rate ?? 0.0,
//             "amount": child.amount ?? 0.0,
//             "contractStartDate": child.contractStartDate ?? '',
//             "contractEndDate": child.contractEndDate ?? '',
//             // "licenceEndDate": child.licenceEndDate ?? '',
//             "taxID": child.taxID ?? 1,
//             "cTaxamt": child.cTaxamt ?? 0.0,
//             "sTaxamt": child.sTaxamt ?? 0.0,
//             "iTaxamt": child.iTaxamt ?? 0.0,
//             "netamt": child.netamt ?? 0.0,
//             "Period": child.period,
//           });
//         }
//
//         // Select first child by default (you can change this logic)
//         if (contractChildIds.isNotEmpty || itemIds.isNotEmpty) {
//           selectedContractChildId.value = contractChildIds.first;
//           selectedItemChildId.value = itemIds.first;
//         }
//
//       }
//
//       // ────────────────────────────────────────────────
//       // Load Terms & Conditions Child Data
//       // ────────────────────────────────────────────────
//       if (data.getCPriceTermsAndCond != null && data.getCPriceTermsAndCond!.isNotEmpty) {
//         int srNo = 1;
//         for (var item in data.getCPriceTermsAndCond!) {
//           final srNoStr = srNo.toString();
//
//           termsAndCondChildList.add(
//             TermsAndCondChildModel(
//               cSrNo: srNoStr,
//               cGroupNo: item.cGroupNo?.toString() ?? '',
//               cParameterName: item.cParameterName ?? '',
//               cParameterValue: item.cParameterValue ?? '',
//               cPriceTermsAndCondID: item.cPriceTermsAndCondID?.toString() ?? '',
//             ),
//           );
//
//           TermsAndCondChildSavedList.add({
//             'cSrNo': srNoStr,
//             'cGroupNo': item.cGroupNo?.toString() ?? '',
//             'cParameterName': item.cParameterName ?? '',
//             'cParameterValue': item.cParameterValue ?? '',
//             'cPriceTermsAndCondID': item.cPriceTermsAndCondID?.toString() ?? '',
//           });
//
//           srNo++;
//         }
//       }
//
//       // ────────────────────────────────────────────────
//       // Final steps
//       // ────────────────────────────────────────────────
//       calculateTotals();
//
//       print("Contract Loaded Successfully → ID: ${data.contractId}");
//       print("Children count: ${contractChild.length}");
//       print("Selected child ID: ${selectedContractChildId.value}");
//
//       update(); // Very important for GetX to refresh UI
//     } catch (e, stack) {
//       print("Error loading contract: $e");
//       print("Stack trace: $stack");
//
//       Get.snackbar(
//         "Error",
//         "Failed to load contract: $e",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//         duration: const Duration(seconds: 4),
//       );
//     } finally {
//       isLoading2(false);
//       update();
//     }
//   }
//   Future<void> viewLicenceCall(String contractChildId) async {
//
//     isLoading13.value = true;
//
//     try {
//
//       final response = await APICall().viewLicenceNoResponse(contractChildId);
//
//       /// 🔥 CLEAR OLD DATA
//       getSerialNos.clear();
//       contractPrefixChildId = 0;
//
//       if (response.succeeded == true &&
//           response.data != null &&
//           response.data!.isNotEmpty) {
//
//         final licenceList = response.data!;
//
//         /// ✅ Correct assignment
//         getSerialNos.assignAll(licenceList);
//
//         /// Save prefix ID
//         contractPrefixChildId =
//             licenceList.first.contractPrefixChildId ?? 0;
//
//         /// Init controllers
//         initSerialControllers(licenceList.length);
//
//         /// Fill controllers
//         for (int i = 0; i < licenceList.length; i++) {
//
//           serialNoControllers[i].text =
//               licenceList[i].machineSrNo ?? "";
//
//           startDateControllers[i].text =
//               licenceList[i].startDate ?? "";
//
//           endDateControllers[i].text =
//               licenceList[i].endDate ?? "";
//
//           contractPrefixChildIds[i] =
//               licenceList[i].contractPrefixChildId ?? 0;
//         }
//         print("✅ EDIT MODE → Data Loaded");
//
//       } else {
//
//         /// ADD MODE
//         contractPrefixChildId = 0;
//         print("➕ ADD MODE → No Licence Found");
//       }
//
//     } catch (e) {
//       print("Error loading licence: $e");
//     } finally {
//       isLoading13.value = false;
//     }
//   }
//   // Future<void> viewLicenceCall(String contractChildId) async {
//   //   isLoading13(true);
//   //   update();
//   //
//   //   try {
//   //     final response =
//   //     await APICall().viewLicenceNoResponse(contractChildId);
//   //
//   //     serialNoControllers.clear();
//   //     startDateControllers.clear();
//   //     endDateControllers.clear();
//   //
//   //     if (response.succeeded == true &&
//   //         response.data != null &&
//   //         response.data!.isNotEmpty) {
//   //
//   //       final licenceList = response.data!;
//   //
//   //       contractPrefixChildId =
//   //           licenceList[0].contractPrefixChildId ?? 0;
//   //
//   //       initSerialControllers(licenceList.length);
//   //
//   //       for (int i = 0; i < licenceList.length; i++) {
//   //         serialNoControllers[i].text =
//   //             licenceList[i].machineSrNo ?? "";
//   //
//   //         startDateControllers[i].text =
//   //             licenceList[i].startDate ?? "";
//   //
//   //         endDateControllers[i].text =
//   //             licenceList[i].endDate ?? "";
//   //       }
//   //
//   //     } else {
//   //       /// 🔥 No serial found (ADD MODE)
//   //       contractPrefixChildId = 0;
//   //     }
//   //
//   //     update();
//   //
//   //   } catch (e) {
//   //     print("Error loading licence: $e");
//   //   } finally {
//   //     isLoading13(false);
//   //     update();
//   //   }
//   // }
//   // Future<void> viewLicenceCall(String contractChildId) async {
//   //   isLoading13(true);
//   //   update();
//   //
//   //   try {
//   //     final response =
//   //     await APICall().viewLicenceNoResponse(contractChildId);
//   //
//   //     if (response.succeeded == true &&
//   //         response.data != null &&
//   //         response.data!.isNotEmpty) {
//   //
//   //       final licenceList = response.data!;
//   //
//   //       /// Save prefix id from API
//   //       contractPrefixChildId =
//   //           licenceList[0].contractPrefixChildId ?? 0;
//   //
//   //       /// Initialize controllers
//   //       initSerialControllers(licenceList.length);
//   //
//   //       /// Fill data
//   //       for (int i = 0; i < licenceList.length; i++) {
//   //         serialNoControllers[i].text =
//   //             licenceList[i].machineSrNo ?? "";
//   //
//   //         startDateControllers[i].text =
//   //             licenceList[i].startDate ?? "";
//   //
//   //         endDateControllers[i].text =
//   //             licenceList[i].endDate ?? "";
//   //       }
//   //
//   //       update();
//   //     }
//   //   } catch (e) {
//   //     print("Error loading licence: $e");
//   //   } finally {
//   //     isLoading13(false);
//   //     update();
//   //   }
//   // }
//
//   void addLicenceNoCall(
//       String contractPrefixChildId,
//       int contractId,
//       int contractChildId,
//       int itemID,
//       String machineSrNo,
//       String startDate,
//       String endDate,
//       String crBy,
//       String from,
//       ) {
//     isLoading12(true);
//     addSerialNosObs = APICall().addLicenceResponse(
//         contractPrefixChildId,
//         contractId,
//         contractChildId,
//         itemID,
//         machineSrNo,
//         startDate,
//         endDate,
//         crBy);
//     addSerialNosObs.then((value) {
//       addSerialNos.add(value);
//       isLoading12(false);
//       update();
//       if (value.status == 200) {
//     //    Get.off(ContractRegistrationList());
//         Get.back();
//         Get.snackbar(
//           'Alert',
//           AppStrings.ADD_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.green,
//         );
//         print("testing");
//       } else if (value.status == 201) {
//         Get.snackbar(
//           'Alert',
//           " Licence No  Not Found",
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//         print("testing");
//       } else {
//         Get.snackbar(
//           'Alert',
//           AppStrings.NOT_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//       }
//     });
//   }
//
//   void addContractCall(
//     String contractId,
//     String contractNo,
//     String contractDate,
//     String comId,
//     String address,
//     String purchaseDate,
//     String cp1,
//     String cn,
//     String amcType,
//     String paymentTerms,
//     String priceTermsAndCondID,
//     String gst,
//     String totalAmount,
//     String remarks,
//     String cgstamt,
//     String sgstamt,
//     String igstamt,
//     String total,
//     String crby,
//     String status,
//     List<Map<String, dynamic>> contractRegistrationChilds,
//     List<Map<String, dynamic>> cPriceTermsAndCondChilds,
//     String from,
//   ) {
//     isLoading1(true);
//     addContractObs = APICall().addContractResponse(
//       contractId,
//       contractNo,
//       contractDate,
//       comId,
//       address,
//       purchaseDate,
//       cp1,
//       cn,
//       amcType,
//       paymentTerms,
//       priceTermsAndCondID,
//       gst,
//       totalAmount,
//       remarks,
//       cgstamt,
//       sgstamt,
//       igstamt,
//       total,
//       crby,
//       status,
//       contractRegistrationChilds,
//       cPriceTermsAndCondChilds,
//     );
//     addContractObs.then((value) {
//       addContract.add(value);
//       isLoading1(false);
//       update();
//       if (value.status == 200) {
//         Get.off(ContractRegistrationList());
//         Get.snackbar(
//           'Alert',
//           AppStrings.ADD_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.green,
//         );
//         print("testing");
//       } else if (value.status == 201) {
//         Get.snackbar(
//           'Alert',
//           " Contract Source Not Found",
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//         print("testing");
//       } else {
//         Get.snackbar(
//           'Alert',
//           AppStrings.NOT_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//       }
//     });
//   }
//
//   void editContractCall(
//     String contractId,
//     String contractNo,
//     String contractDate,
//     String comId,
//     String address,
//     String purchaseDate,
//     String cp1,
//     String cn,
//     String amcType,
//     String paymentTerms,
//     String priceTermsAndCondID,
//     String gst,
//     String totalAmount,
//     String remarks,
//     String cgstamt,
//     String sgstamt,
//     String igstamt,
//     String total,
//     String crby,
//     String status,
//     List<Map<String, dynamic>> contractRegistrationChilds,
//     List<Map<String, dynamic>> cPriceTermsAndCondChilds,
//     String from,
//   ) {
//     isLoading1(true);
//     addContractObs = APICall().editContractResponse(
//       contractId,
//       contractNo,
//       contractDate,
//       comId,
//       address,
//       purchaseDate,
//       cp1,
//       cn,
//       amcType,
//       paymentTerms,
//       priceTermsAndCondID,
//       gst,
//       totalAmount,
//       remarks,
//       cgstamt,
//       sgstamt,
//       igstamt,
//       total,
//       crby,
//       status,
//       contractRegistrationChilds,
//       cPriceTermsAndCondChilds,
//     );
//     addContractObs.then((value) {
//       addContract.add(value);
//       isLoading1(false);
//       update();
//       if (value.status == 200) {
//         Get.off(ContractRegistrationList());
//         Get.snackbar(
//           'Alert',
//           AppStrings.ADD_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.green,
//         );
//         print("testing");
//       } else if (value.status == 201) {
//         Get.snackbar(
//           'Alert',
//           value.message.toString(),
//           // " Contract Source Not Found",
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//         print("testing");
//       } else {
//         Get.snackbar(
//           'Alert',
//           AppStrings.NOT_DATA.toString(),
//           mainButton: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text(
//               'Close',
//               style: TextStyle(
//                 color: AppColors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           icon: Icon(Icons.notification_add, color: AppColors.white),
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//       }
//     });
//   }
//
//   getContractRegistrationCall(String SearchKeyword,String TodayContract) async {
//     isLoading5(true);
//     getAllContractRegistrationObs = APICall().getContractRegistrationResponse(SearchKeyword, TodayContract);
//     getAllContractRegistrationObs.then((value) {
//       getAllContractRegistrationList.clear();
//       if (value.data != null) {
//         reContractNoController.text = value.data![0].reContractNo ?? "";
//         getAllContractRegistrationList.addAll(
//           value.data!.map(
//             (data) => GetAllContractRegistrationModel(data: [data]),
//           ),
//         );
//       }
//       isLoading5(false);
//       update();
//     });
//   }
//
//   deleteContractCAll(String contractId) async {
//     isLoading7(true);
//     try {
//       deleteContractObs = APICall().deleteContractResponse(contractId);
//       deleteContractObs.then((value) {
//         deleteContract.clear();
//         isLoading7(false);
//         update();
//
//         if (value.status == 200) {
//           print("Contract deleted Successfully");
//           Get.offAll(ContractRegistrationList());
//           Get.snackbar(
//             'Alert',
//             "Contract deleted Successfully",
//             colorText: AppColors.white,
//             backgroundColor: Colors.green,
//           );
//         } else {
//           print("Error: Unknown response");
//           Get.snackbar(
//             "Error",
//             "Failed to delete Contract",
//             colorText: AppColors.white,
//             backgroundColor: Colors.orange,
//           );
//         }
//       });
//     } catch (e) {
//       isLoading7(false);
//       print("Exception in deleteContractCAll: $e");
//       Get.snackbar(
//         "Error",
//         "Failed to delete Contract",
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//       );
//     }
//   }
//
//   getBookingTermsAndConditionCall(String SearchKeyword) {
//     print("test 1");
//     isLoading8(true);
//     getAllTermsAndCondObs = APICall().getTermsAndCondResponse(SearchKeyword);
//     print("test 2");
//     getAllTermsAndCondObs
//         .then((value) {
//           getAllTermsAndCondList.clear();
//           print("test 3");
//           getAllTermsAndCondList.add(GetAllTermsAndCondModel(data: value.data));
//
//           print("test 4");
//           update();
//
//           print("test 5");
//           isLoading8(false);
//         })
//         .catchError((error) {
//           isLoading8(false);
//           print("Error fetching Booking TermsAndCondition: $error");
//         });
//   }
//
//   getBookingPriceTermsAndConditionsCall(String Id) async {
//     isLoading7(true);
//     try {
//       getTermsAndCondByIDObs = APICall().viewTermsAndCondByIDResponse(Id);
//       var value = await getTermsAndCondByIDObs;
//       getTermsAndCondByID.clear();
//       getTermsAndCondByID.clear();
//       TermsAndCondChildSavedList.clear();
//
//       getTermsAndCondByID.add(GetTermsAndCondByIDModel(data: value.data));
//       if (value.data != null && value.data!.isNotEmpty) {
//         int srNo = 1;
//         if (value.data != null && value.data!.isNotEmpty) {
//           int srNo = 1;
//
//           for (var item in value.data![0].getTandCChild ?? []) {
//             /// UI list
//             termsAndCondChildList.add(
//               TermsAndCondChildModel(
//                 cSrNo: srNo.toString(),
//                 cGroupNo: item.groupNo?.toString() ?? '',
//                 cParameterName: item.parameterName ?? '',
//                 cParameterValue: item.parameterValue ?? '',
//                 cPriceTermsAndCondID:
//                     item.priceTermsAndCondID?.toString() ?? '',
//               ),
//             );
//
//             /// API list
//             TermsAndCondChildSavedList.add({
//               'cSrNo': srNo.toString(),
//               'cGroupNo': item.groupNo?.toString() ?? '',
//               'cParameterName': item.parameterName ?? '',
//               'cParameterValue': item.parameterValue ?? '',
//               'cPriceTermsAndCondID':
//                   item.priceTermsAndCondID?.toString() ?? '',
//             });
//
//             srNo++;
//           }
//
//           print('Populated Terms and Conditions: $TermsAndCondChildSavedList');
//         }
//
//         update();
//       }
//     } catch (error) {
//       print('Error fetching Price Terms and Conditions: $error');
//       Get.snackbar(
//         'Error',
//         'Failed to load terms and conditions',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading7(false);
//     }
//   }
//
//   clearContractForm() {
//     contractDateController.clear();
//     purchaseDateController.clear();
//     contactPersonController.clear();
//     contactNoController.clear();
//     addressController.clear();
//     aMCTypeController.clear();
//
//     totalBlocksController.clear();
//     paymentTermsController.clear();
//     remarksChargesController.clear();
//     selectedCompany.value = "Select Company";
//     selectedCompanyID.value = "";
//     complainController.contactNoController.clear();
//     complainController.contactPersonController.clear();
//     complainController.addressController.clear();
//     bPriceTermsAndCondIDController.clear();
//     bTermsAndCondTitleController.clear();
//     bParameterNameController.clear();
//     bParameterValueController.clear();
//     contractChild.clear();
//     contractChildSavedList.clear();
//     termsAndCondChildList.clear();
//     TermsAndCondChildSavedList.clear();
//     bPriceTermsAndCondIDController.clear();
//     bTermsAndCondTitleController.clear();
//     contractChild.clear();
//     contractChildSavedList.clear();
//     termsAndCondChildList.clear();
//     TermsAndCondChildSavedList.clear();
//     calculateTotals();
//     update();
//   }
// }
