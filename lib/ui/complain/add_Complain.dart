import 'dart:convert';
import 'dart:typed_data';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:signature/signature.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Controller.dart';
import 'complain_List.dart';

class AddComplain extends StatefulWidget {
  final String? from;
  final String? ComplainId;
  final String? ComplainNo;

  AddComplain({super.key, this.from, this.ComplainId, this.ComplainNo});

  @override
  State<AddComplain> createState() => _AddComplainState();
}

class _AddComplainState extends State<AddComplain> {
  ComplainController complainController = Get.put(ComplainController());

  final Utils _utils = Utils();
  String? signatureBase64;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.from == "Edit") {
        complainController.getComplainTypeCall(); // ⭐ FIRST load complain types
        complainController.viewComplainRegistrationObsCall(widget.ComplainId!);
      } else {
        complainController.generateComplainNo().then((complainNo) {
          complainController.complainNumberController.text = complainNo;
        });
         complainController.getProblemsCall();
        // complainController.getComplainTypeCall();
         complainController.clearComplainForm();
        complainController.complainDateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(DateTime.now());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Scaffold(
        backgroundColor: AppColors.grey1,
        appBar: AppBar(
          backgroundColor: AppColors.appColor,
          centerTitle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          leading: IconButton(
            onPressed: () => Get.to(ComplainList()),
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add"
                ? 'Add Complain Registration'
                : 'Edit Complain Registration',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: "roboto",
              fontWeight: FontWeight.bold,
              fontSize: Get.width / AppFontsSize.appHeaderTextSize,
            ),
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            Obx(
              () =>
                  complainController.isLoading2.value ||
                      complainController.isLoading5.value
                  ? displayLoader()
                  : SingleChildScrollView(
                      padding: EdgeInsets.only(
                        left: Get.width / 20,
                        right: Get.width / 20,
                        top: Get.width / 28,
                        bottom: Get.width / 10,
                      ),
                      child: Column(
                        children: [
                          complainView(),
                          SizedBox(height: Get.width / 25),
                          // Submit / Update Button
                          // Container(
                          //   width: Get.width / 2,
                          //   decoration: BoxDecoration(
                          //     color: AppColors.appColor,
                          //     borderRadius: BorderRadius.circular(
                          //       Get.width / 30,
                          //     ),
                          //   ),
                          //   child: TextButton(
                          //     onPressed: () => saveComplain(),
                          //     child: Text(
                          //       widget.from == "Add" ? "SUBMIT" : "UPDATE",
                          //       style: TextStyle(
                          //         color: AppColors.white,
                          //         fontFamily: "roboto",
                          //         fontSize: 18,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          if (GetStorage().read("UserType") == "1" ||
                              widget.from == "Add")
                            Center(
                              child: SizedBox(
                                width: Get.width / 2,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () => saveComplain(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.appColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        Get.width / 30,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    widget.from == "Add" ? "SUBMIT" : "UPDATE",
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          SizedBox(height: Get.width / 10),
                        ],
                      ),
                    ),
            ),
            Obx(
              () =>
                  complainController.isLoading2.value ||
                      complainController.isLoading5.value
                  ? displayLoader()
                  : SizedBox(),
            ),
          ],
        ),
      ),
    );
  }

  Widget complainView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lead No (Only in Edit)
        // if (widget.from == "Edit") ...[
        //
        // ],
        _utils.buildLabel("Complain Number"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          readOnly: true,
          controller: complainController.complainNumberController,
          hintText: "Complain Number",
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Complain Date"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          readOnly: true,
          controller: complainController.complainDateController,
          hintText: "Complain Date",
          onTap: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              complainController.complainDateController.text = DateFormat(
                'dd/MM/yyyy',
              ).format(picked);
            }
          },

          // onTap: () async {
          //   DateTime? pickedDate = await showDatePicker(
          //     context: context,
          //     initialDate: DateTime.now(),
          //     firstDate: DateTime(2000),
          //     lastDate: DateTime(2100),
          //   );
          //
          //   if (pickedDate == null) return;
          //
          //   DateTime now = DateTime.now();
          //
          //   DateTime finalDateTime = DateTime(
          //     pickedDate.year,
          //     pickedDate.month,
          //     pickedDate.day,
          //     now.hour,
          //     now.minute,
          //   );
          //
          //   print("FINAL DATETIME => $finalDateTime");
          //
          //   complainController.complainDateController.text =
          //       DateFormat('dd/MM/yyyy hh:mm a').format(finalDateTime);
          // },
        ),

        // SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Serial No.")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          controller: complainController.serialNoController,
          hintText: "Enter Serial No",
          onChanged: (val) {
            if (val.length >= 1) {
              complainController.getServiceDataBySerialNoCall(val);
            }
          },
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Customer Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: complainController.customerNameController,
          hintText: "Customer Name",
          // readOnly: true
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Item Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: complainController.itemTextController,
          hintText: "Item Name",
          // readOnly: true
        ),
        SizedBox(height: Get.width / 25),

        _utils.buildLabel("Address"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: complainController.addressController,
          hintText: "Address",
          readOnly: true,
        ),

        _utils.buildLabel("MobileNo"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: complainController.mobileNoController,
          hintText: "MobileNo",
        ),


        _utils.buildLabel("Remarks"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: complainController.remarksController,
          hintText: "Remarks",
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Other Problem "),
        SizedBox(height: Get.width / 40),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(Get.width / 28),
            border: Border.all(color: Colors.grey),
          ),
          child: TypeAheadField<String>(
            // ✅ NEW FIELD (instead of textFieldConfiguration)
            builder: (context, controller, focusNode) {
              return TextFormField(
                controller: complainController.otherProblemController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: "Search Other Problem ",
                  border: InputBorder.none,
                ),
              );
            },

            suggestionsCallback: (pattern) {
              return complainController.getAllProblemList
                  .expand((e) => e.data!)
                  .where(
                    (d) => (d.otherProblem ?? "").toLowerCase().contains(
                      pattern.toLowerCase(),
                    ),
                  )
                  .map((d) => d.otherProblem ?? "")
                  .toList();
            },

            itemBuilder: (context, suggestion) {
              return ListTile(title: Text(suggestion));
            },

            // ✅ REQUIRED in v5
            onSelected: (value) {
              final data = complainController.getAllProblemList
                  .expand((e) => e.data ?? [])
                  .firstWhere((d) => d.otherProblem == value);

              complainController.otherProblemController.text = value;
              // complainController.selectedItem.value = value;
              // complainController.selectedItemID.value = (data.itemID ?? 0)
              //     .toString();
            },

            // ✅ optional
            emptyBuilder: (context) => Padding(
              padding: EdgeInsets.all(10),
              child: Text("No Item Found"),
            ),
          ),
        ),
        // if (GetStorage().read("UserType") == 1)
        //   SizedBox(height: Get.width / 25),
        // if (GetStorage().read("UserType") == 1)
        //   Row(
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     children: [_utils.buildLabel("Problem  Status")],
        //   ),
        // if (GetStorage().read("UserType") == 1)
        //   SizedBox(height: Get.width / 25),
        // if (GetStorage().read("UserType") == 1)
        //   Row(
        //     mainAxisAlignment: MainAxisAlignment.start,
        //     children: [
        //       Expanded(
        //         child: Container(
        //           child: DropdownSearch<String>(
        //             items: complainController.statusList,
        //             selectedItem: complainController.status.value,
        //             popupProps: PopupProps.menu(
        //               constraints: BoxConstraints(maxHeight: Get.width / 2),
        //               showSearchBox: true,
        //             ),
        //             dropdownDecoratorProps: DropDownDecoratorProps(
        //               dropdownSearchDecoration: InputDecoration(
        //                 filled: true,
        //                 fillColor: AppColors.white,
        //                 border: OutlineInputBorder(
        //                   borderRadius: BorderRadius.circular(12),
        //                 ),
        //               ),
        //             ),
        //             onChanged: (value) {
        //               if (value == null || value.isEmpty) {
        //                 complainController.status.value = "Pending";
        //                 complainController.statusId = "0";
        //               } else {
        //                 complainController.status.value = value;
        //                 complainController.statusId =
        //                     complainController.statusModeMap[value] ?? "0";
        //               }
        //             },
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // SizedBox(height: Get.width / 25),
        // _utils.buildLabel("Other Problem "),
        // SizedBox(height: Get.width / 40),
        // _utils.buildTextField(
        //   controller: complainController.otherProblemController,
        //   hintText: "Other Problem ",
        // ),
        //
        // SizedBox(height: Get.width / 25),
        // if (signatureBase64 != null && signatureBase64!.isNotEmpty)
        //   Container(
        //     padding: EdgeInsets.all(8),
        //     decoration: BoxDecoration(
        //       border: Border.all(color: Colors.grey),
        //       borderRadius: BorderRadius.circular(8),
        //     ),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Text(
        //           "Signature Preview",
        //           style: TextStyle(fontWeight: FontWeight.bold),
        //         ),
        //         SizedBox(height: Get.width / 25),
        //         Image.memory(
        //           base64Decode(signatureBase64!),
        //           height: Get.width / 2,
        //           fit: BoxFit.contain,
        //         ),
        //       ],
        //     ),
        //   ),
      ],
    );
  }

  void saveComplain() {
    if (complainController.serialNoController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please  Enter Serial No",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (complainController.otherProblemController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Enter Other Problem",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    // String statusToSend = (complainController.statusId.isEmpty)
    //     ? "0"
    //     : complainController.statusId;
    //
    // String problemsID = complainController.selectedComplainTypeIDList.join(",");
    // String problemsDecName = complainController.selectedComplainTypeList.join(
    //   ",",
    // );
   // print("Status ID ==> ${statusToSend}");

    if (widget.from == "Edit") {
      complainController.editComplainCall(
        widget.ComplainId.toString(),
        complainController.complainNumberController.text,
        complainController.serviceID, // int ✅
        complainController.complainDateController.text, // ✅ correct
        complainController.addressController.text,      // ✅ correct
        complainController.mobileNoController.text,     // ✅ correct
        complainController.customerNameController.text, // ✅ correct
        complainController.serialNoController.text,     // ✅ correct
        complainController.itemID,                      // int ✅
        complainController.otherProblemController.text,
        complainController.remarksController.text,
        "Edit", //
      );
    } else {
      complainController.addComplainCall(
        "0",
        complainController.complainNumberController.text,
        complainController.serviceID, // int ✅
        complainController.complainDateController.text,
        complainController.addressController.text,
        complainController.mobileNoController.text,
        complainController.customerNameController.text,
        complainController.serialNoController.text,
        complainController.itemID, // int ✅
        complainController.otherProblemController.text,
        complainController.remarksController.text,
        "Add", //            // from,
      );
    }
  }

  String getFinancialYear() {
    DateTime now = DateTime.now();

    int startYear;
    int endYear;

    // Financial year starts from April
    if (now.month >= 4) {
      startYear = now.year;
      endYear = now.year + 1;
    } else {
      // Jan, Feb, March
      startYear = now.year - 1;
      endYear = now.year;
    }

    return "${startYear.toString().substring(2)}${endYear.toString().substring(2)}";
  }

  // String getFinancialYear() {
  //   DateTime now = DateTime.now();
  //   int currentYear = now.year;
  //   int nextYear = currentYear + 1;
  //   String shortFinancialYear =
  //       "${currentYear.toString().substring(2)}${nextYear.toString().substring(
  //       2)}";
  //   return shortFinancialYear;
  // }
  // onChanged: (val) {
  //   var item = complainController.companyList.firstWhere(
  //         (e) => e.data!.first.companyName == val,
  //   );
  //
  //   complainController.selectedCompanyID =
  //       item.data!.first.comId.toString();
  //
  //   complainController.selectedCompany.value = val!;
  //
  //   // 🚫 DO NOT CALL API when Contact No gave data
  //   if (!complainController.isContactNoData.value) {
  //     complainController.getComplainDataCall(
  //       complainController.selectedCompanyID.toString(),
  //     );
  //   }
  // },
}
