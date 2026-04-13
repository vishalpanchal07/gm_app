import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Charges_Controller.dart';
import '../../controller/complain_Controller.dart';
import '../dashboard/dashbaord_screen.dart';
import 'add_Complain.dart';
import 'complain_Charges_Screen.dart';

class ComplainList extends StatefulWidget {
  String? from;
  String? status;
  ComplainList({super.key, this.from,this.status});


  @override
  State<ComplainList> createState() => _ComplainListState();
}

class _ComplainListState extends State<ComplainList> {
  ComplainController complainController = Get.put(ComplainController());
  ComplainChargesController complainChargesController = Get.put(
    ComplainChargesController(),
  );
  DateTime? Date;

  DateTime date = DateTime.now();
  @override
  void initState() {

    GetStorage().write("todayComplain", widget.from == "dash");
    GetStorage().write("todayComplainList", widget.from == "dash"?"${date}" : "");

    GetStorage().write("todaySolve", widget.from == "todaySolveComplain");

    // FIXED KEY (must match: "overDueDate")
    GetStorage().write("overDueDate", widget.from == "overDueDateComplain");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      complainController.getGetAllComplainRegistrationCall(
        "",
        widget.from == "dash" ? "${date}" : "",
        "",
        "",
        widget.status ?? ""
      );
      complainController.assignDateController.text = DateFormat(
        'dd/MM/yyyy',
      ).format(DateTime.now());

      complainController.getUserCall();
      complainController.getPackageCall();
    });
    // TODO: implement initState
    super.initState();
  }
  void _makePhoneCall(String phoneNumber) async {
    final Uri uri = Uri.parse("tel:$phoneNumber");

    try {
      await launchUrl(uri);
    } catch (e) {
      print("Error: $e");
    }
  }
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: WillPopScope(
        onWillPop: () async {
          Get.offAll(DashBoardScreen());

          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            backgroundColor: AppColors.appColor,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            title: Text(
              "Complain Registration",
              style: TextStyle(
                fontFamily: "roboto",
                fontWeight: FontWeight.bold,
                color: AppColors.white,
                fontSize: Get.width / AppFontsSize.appHeaderTextSize,
              ),
            ),
            leading: IconButton(
              onPressed: () {
                Get.to(DashBoardScreen());
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: Get.width/33,),
                  _buildSearchBar(),
                  Expanded(
                    child: Obx(() {
                      if (complainController.isLoading5.value) {
                        return displayLoader();
                      } else {
                        if (complainController
                            .getAllComplainRegistrationList
                            .isEmpty) {
                          return Center(
                            child: Text(
                              'No Complain data found ',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize:
                                    Get.width / AppFontsSize.appRegularTextSize,
                                fontFamily: "roboto",
                              ),
                            ),
                          );
                        } else {
                          return Scrollbar(
                            thickness: 8,
                            thumbVisibility: true,
                            interactive: true,
                            trackVisibility: true,
                            radius: Radius.circular(10),
                            child: ListView.builder(
                              itemCount: complainController
                                  .getAllComplainRegistrationList
                                  .length,
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5,
                              ),
                              itemBuilder: (context, index) {
                                final expenseList = complainController
                                    .getAllComplainRegistrationList[index];

                                return Column(
                                  children: expenseList.data!.map((complain) {
                                    return Card(
                                      color: AppColors.white,
                                      margin: EdgeInsets.symmetric(
                                        horizontal: Get.width * 0.03,
                                        vertical: Get.width * 0.015,
                                      ),

                                      // color: (complain.workingStatus == true)
                                      //     ? Colors.green.shade50   // Light green when started
                                      //     : Colors.white,          // Normal white when not started

                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          Get.width * 0.04,
                                        ),
                                      ),
                                      elevation: 5,
                                      child: Padding(
                                        padding: EdgeInsets.all(
                                          Get.width * 0.04,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      // Expanded(
                                                      //   child: CircleAvatar(
                                                      //     radius: Get.width / 14,
                                                      //     backgroundColor: AppColors.appColor.withOpacity(0.15,),
                                                      //     child: Text(
                                                      //       complain.complainNo.toString() ?? "",
                                                      //       style: TextStyle(fontSize: Get.width / 12,
                                                      //         fontWeight: FontWeight.bold,
                                                      //         color: AppColors.appColor,
                                                      //       ),
                                                      //     ),
                                                      //   ),
                                                      //   flex: 1,
                                                      // ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                          alignment: Alignment.center,
                                                          // padding: EdgeInsets.all(12),
                                                          decoration: BoxDecoration(
                                                            color: AppColors.appColor.withOpacity(0.12),
                                                            borderRadius: BorderRadius.circular(8),
                                                            border: Border.all(color: AppColors.appColor.withOpacity(0.4)),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: Colors.black.withOpacity(0.08),
                                                                blurRadius: 6,
                                                                offset: Offset(0, 3),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Text(
                                                            complain.complainNo?.toString() ?? "",
                                                            style: TextStyle(
                                                              fontSize: Get.width / 14,
                                                              fontWeight: FontWeight.bold,
                                                              color: AppColors.appColor,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 3,
                                                        child: Column(
                                                          children: [
                                                            Text(" ${complain.customerName ?? ''}",
                                                              style: TextStyle(
                                                                color: AppColors.black,
                                                                fontWeight: FontWeight.bold,
                                                                fontSize: Get.width / 22,
                                                                fontFamily: 'roboto',
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                    ],
                                                  ),
                                                  Divider(
                                                    height: Get.width / 17,
                                                  ),
                                                  _buildInfoRow(  "Serial No  ", complain.serialNo ?? ''),
                                                  _buildInfoRow(  "Complain Date  ", complain.complainDate ?? ''),
                                                  _buildInfoRow(  "Item Name  ", complain.itemName ?? ''),
                                               //   _buildInfoRow(  "Mobile No  ", complain.mobileNo ?? ''),
                                                  _buildInfoRow(  "Address  ", complain.address ?? ''),
                                                  _buildInfoRow(  "Other Problem  ", complain.otherProblem ?? ''),
                                                  _buildInfoRow(  "Eng Assign Name  ", complain.assignName ?? ''),
                                                  _buildInfoRow(  "Eng Assign Date  ", complain.assigneDate ?? ''),
                                                  _buildInfoRow(  "Eng Assign Mobile No  ", complain.assignMobileNoName ?? ''),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                    //  top: Get.width / 35,
                                                      //left: Get.width / 9,
                                                      right: Get.width / 25,
                                                      bottom: Get.width / 35,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.white,
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        GestureDetector(
                                                          child: Container(
                                                            child: Text(
                                                              "Mobile No     :",
                                                              maxLines: 5,
                                                              overflow: TextOverflow.ellipsis,
                                                              style: TextStyle(
                                                                fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                                                                fontFamily: "Plus",
                                                                letterSpacing: 1.0,
                                                                color: AppColors.black,
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            ),
                                                            width: MediaQuery.sizeOf(context).width / 3,
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Row(
                                                            children: [
                                                              Expanded(
                                                                child: Text(
                                                                  "${complain.mobileNo.toString()}",
                                                                  maxLines: 5,
                                                                  overflow: TextOverflow.ellipsis,
                                                                  style: TextStyle(
                                                                    fontSize: MediaQuery.sizeOf(context).width / AppFontsSize.appRegularTextSize,
                                                                    fontFamily: "Plus",
                                                                    letterSpacing: 1.0,
                                                                    color: AppColors.black,
                                                                    fontWeight: FontWeight.bold,
                                                                  ),
                                                                ),
                                                              ),
                                                              Card(
                                                                child: IconButton(
                                                                  icon: Icon(Icons.call, color: Colors.green),
                                                                  onPressed: () => _makePhoneCall(complain.mobileNo.toString()),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  // Row(
                                                  //   children: [
                                                  //     Expanded(
                                                  //       child: Text(
                                                  //         "Contact Person : ",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.grey,
                                                  //           fontWeight:
                                                  //               FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //     Expanded(
                                                  //       child: Text(
                                                  //         "${complain.contactPerson ?? ''}",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.black,
                                                  //           fontWeight:
                                                  //           FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                  // SizedBox(
                                                  //   height: Get.width / 44,
                                                  // ),
                                                  //
                                                  // Row(
                                                  //   children: [
                                                  //     Text(
                                                  //       "ContactNo : ",
                                                  //       style: TextStyle(
                                                  //         color: AppColors.grey,
                                                  //         fontWeight:
                                                  //             FontWeight.bold,
                                                  //         fontSize: Get.width / 22,
                                                  //         fontFamily: 'roboto',
                                                  //       ),
                                                  //     ),
                                                  //     Text(
                                                  //       "${complain.contactNo ?? ''}",
                                                  //       style: TextStyle(
                                                  //         color: AppColors.black,
                                                  //         fontWeight:
                                                  //         FontWeight.bold,
                                                  //         fontSize: Get.width / 22,
                                                  //         fontFamily: 'roboto',
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                  // SizedBox(
                                                  //   height: Get.width / 44,
                                                  // ),
                                                  // Row(
                                                  //   children: [
                                                  //     Expanded(
                                                  //
                                                  //       child: Text(
                                                  //         "Problem  ",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.grey,
                                                  //           fontWeight:
                                                  //               FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //       flex: 1,
                                                  //     ),
                                                  //     Expanded(
                                                  //       flex: 2,
                                                  //       child: Text(
                                                  //         ": ${complain.problemDesc ?? ''}",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.black,
                                                  //           fontWeight:
                                                  //           FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                  // SizedBox(
                                                  //   height: Get.width / 44,
                                                  // ),
                                                  // Row(
                                                  //   children: [
                                                  //     Expanded(
                                                  //       child: Text(
                                                  //         'Other Problem',
                                                  //         style: TextStyle(
                                                  //           color: AppColors.grey,
                                                  //           fontWeight:
                                                  //               FontWeight.w600,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //     Expanded(
                                                  //       child: Text(
                                                  //         ': ${complain.otherProblem ?? ''}',
                                                  //         style: TextStyle(
                                                  //           color: AppColors.black,
                                                  //           fontWeight:
                                                  //           FontWeight.w600,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                  // SizedBox(
                                                  //   height: Get.width / 44,
                                                  // ),
                                                  // Row(
                                                  //   children: [
                                                  //     Expanded(
                                                  //
                                                  //       child: Text(
                                                  //         "Assign Name ",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.grey,
                                                  //           fontWeight:
                                                  //           FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //     Expanded(
                                                  //       child: Text(
                                                  //         ": ${complain.assignName ?? ''}",
                                                  //         style: TextStyle(
                                                  //           color: AppColors.black,
                                                  //           fontWeight:
                                                  //           FontWeight.bold,
                                                  //           fontSize: Get.width / 22,
                                                  //           fontFamily: 'roboto',
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),

                                                  SizedBox(height: Get.width / 44,),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      buildStatus(complain.status.toString(),),
                                                      // Visibility(
                                                      //   visible: complain.address != null && complain.address!.trim().isNotEmpty,
                                                      //   child:
                                                      //   IconButton(
                                                      //     onPressed:() {
                                                      //       complainController.openCompanyMapByAddress(complain.address!,complain.companyName!);
                                                      //     } , icon: Container(
                                                      //       padding: EdgeInsets.all(8),
                                                      //       decoration: BoxDecoration(
                                                      //         color: AppColors.yellow,
                                                      //         borderRadius: BorderRadius.circular(8),
                                                      //       ),
                                                      //       child: Icon(CupertinoIcons.location_solid, color: AppColors.white, size: Get.width / 18,)),),
                                                      //
                                                      // ),

                                                    ],
                                                  ),
                                                  SizedBox(height: Get.width / 44,),

                                                  Container(
                                                    padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Colors.blue.withOpacity(0.4), // 👈 opacity border
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(8), // optional rounded border
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Icon(Icons.play_circle_outline, size: Get.width/16, color: Colors.green),
                                                            SizedBox(width: Get.width/44),
                                                            Text(complain.startTime ?? "-", style: TextStyle(
                                                              fontSize: Get.width/22,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.green,
                                                            ),),
                                                          ],
                                                        ),

                                                        Row(
                                                          children: [
                                                            Icon(Icons.timer_outlined, size: Get.width/16, color: Colors.orange),
                                                            SizedBox(width: Get.width/44),
                                                            Text(complain.duration ?? "-", style: TextStyle(
                                                              fontSize: Get.width/22,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.orange,
                                                            ),),
                                                          ],
                                                        ),

                                                        Row(
                                                          children: [
                                                            Icon(Icons.stop_circle_outlined, size: Get.width/16, color: Colors.red),
                                                            SizedBox(width: Get.width/44),
                                                            Text(complain.endTime ?? "-",
                                                            style: TextStyle(
                                                              fontSize: Get.width/22,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.red,
                                                            ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Divider(),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [


                                                     if (GetStorage().read("UserType") == "1")
                                                        ElevatedButton(
                                                          onPressed: () async {
                                                            GetStorage().write("AssignNo", complain.assignMobileNoName);
                                                            complainController.currentComplainId.value =
                                                                complain.complainId.toString();
                                                            complainController.currentAssignContactNo.value =
                                                                complain.assignMobileNoName ?? "";

                                                            complainController.currentContactNo.value =
                                                                complain.mobileNo ?? "";
                                                            if ((complain.assignUserId ?? 0) > 0) {
                                                              ///  RE-ASSIGN → load existing assign data
                                                              await complainController.viewAssignDataCall(
                                                                    complain.complainId.toString(),
                                                                  );
                                                            } else {
                                                              ///  ASSIGN → clear assign form
                                                              complainController.clearAssignForm();
                                                            }
                                                            openUserAssignPopup();
                                                          },
                                                          child: Text(
                                                            (complain.assignUserId ?? 0) > 0
                                                                ? "Re-Assign"
                                                                : "Assign",
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),

                                                      SizedBox(
                                                        height: Get.width / 44,
                                                      ),


                                                      SizedBox(width: Get.width / 44),

                                                      if (complain.workingStatus == null || complain.workingStatus == false)
                                                      // START BUTTON - With confirmation dialog + active check
                                                        Tooltip(
                                                          message: 'Start Working',
                                                          child: IconButton(
                                                            onPressed: complainController.isLoading11.value
                                                                ? null
                                                                :() async {
                                                              // First: Check if any OTHER complaint is in progress (not solved)
                                                              bool hasActiveInProgress = false;
                                                              for (var wrapper in complainController.getAllComplainRegistrationList) {
                                                                if (wrapper.data != null) {
                                                                  for (var c in wrapper.data!) {
                                                                    if (c.workingStatus == true &&
                                                                        c.status != 1 &&  // Ignore solved complaints
                                                                        c.complainId.toString() != complain.complainId.toString()) {
                                                                      hasActiveInProgress = true;
                                                                      break;
                                                                    }
                                                                  }
                                                                  if (hasActiveInProgress) break;
                                                                }
                                                              }

                                                              // If another is in progress → block with warning
                                                              if (hasActiveInProgress) {
                                                                Get.snackbar(
                                                                  "Active Complaint",
                                                                  "Another complaint is currently in progress. Please complete it first.",
                                                                  backgroundColor: Colors.orange[700],
                                                                  colorText: Colors.white,
                                                                  icon: Icon(Icons.warning, color: Colors.white),
                                                                  duration: Duration(seconds: 4),
                                                                  snackPosition: SnackPosition.TOP,
                                                                );
                                                                return;
                                                              }

                                                              // Show confirmation dialog
                                                              bool? confirm = await Get.defaultDialog<bool>(
                                                                title: "Start Complaint",
                                                                titleStyle: TextStyle(
                                                                  fontWeight: FontWeight.bold,
                                                                  color: AppColors.black,
                                                                  fontSize: Get.width / 22,
                                                                ),
                                                                middleText: "Are you sure you want to start working on this complaint?\n\nComplain No: "
                                                                    "${complain.complainNo}"
                                                                 //   "Company: ${complain.customerName}"
                                                                ,
                                                                middleTextStyle: TextStyle(fontSize: Get.width / 24),
                                                                backgroundColor: Colors.white,
                                                                radius: 15,
                                                                barrierDismissible: false,
                                                                confirm: ElevatedButton(
                                                                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.appColor),
                                                                  onPressed: () => Get.back(result: true),  // Yes
                                                                  child: Text("Yes", style: TextStyle(color: Colors.white)),
                                                                ),
                                                                cancel: ElevatedButton(
                                                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                                                                  onPressed: () => Get.back(result: false),  // No
                                                                  child: Text("No", style: TextStyle(color: Colors.white)),
                                                                ),
                                                              );

                                                              // If user clicked "Yes"
                                                              if (confirm == true) {
                                                                await complainController.addWorkingStatusCall(
                                                                  complain.complainId.toString(),
                                                                );
                                                              }
                                                              // If "No" or dismissed → do nothing
                                                            },
                                                            icon: Container(
                                                              padding: EdgeInsets.all(8),
                                                              decoration: BoxDecoration(
                                                                color: Colors.orange,
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                              child: Icon(
                                                                Icons.play_arrow,
                                                                color: AppColors.white,
                                                                size: Get.width / 18,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      else
                                                      // COMPLAIN CHARGES BUTTON - Keep your safe version with try-catch
                                                        Tooltip(
                                                          message: 'Complain Charges',
                                                          child: IconButton(
                                                            onPressed: () async {
                                                              try {
                                                                // === IMPORTANT FIX: Delete old controller if exists, then create fresh one ===
                                                                if (Get.isRegistered<ComplainChargesController>()) {
                                                                  await Get.delete<ComplainChargesController>(force: true);
                                                                }

                                                                // Create a new fresh controller
                                                                ComplainChargesController complainChargesController =
                                                                Get.put(ComplainChargesController());

                                                                complainChargesController.resetForm();
                                                                GetStorage().write("ComplainID", complain.complainId);
                                                                complainChargesController.currentComplainNo.value = complain.complainNo.toString();
                                                                complainChargesController.currentContactNo.value = complain.mobileNo.toString();
                                                                await complainChargesController.viewSolveDataCall(
                                                                  complain.complainId.toString(),
                                                                );

                                                                bool hasExistingData =
                                                                    complainChargesController.getSolveByID.isNotEmpty;

                                                                Get.to(() => complain_Charges_Screen(
                                                                  from: hasExistingData ? "Edit" : "Add",
                                                                  ComplainId: complain.complainId.toString(),
                                                                  Status: complain.status.toString(),
                                                                ));

                                                              } catch (e) {
                                                                Get.snackbar(
                                                                  "Error",
                                                                  "Failed to load charges data",
                                                                  backgroundColor: Colors.red,
                                                                  colorText: Colors.white,
                                                                );
                                                              }
                                                            },
                                                            icon: Container(
                                                              padding: EdgeInsets.all(8),
                                                              decoration: BoxDecoration(
                                                                color: AppColors.yellow,
                                                                borderRadius: BorderRadius.circular(8),
                                                              ),
                                                              child: Icon(
                                                                Icons.person,
                                                                color: AppColors.white,
                                                                size: Get.width / 18,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      SizedBox(
                                                        height: Get.width / 44,
                                                      ),
                                                      Tooltip(
                                                        message:
                                                            'Edit Complain ',
                                                        child: IconButton(
                                                          onPressed: () {
                                                            GetStorage().write("ComplaiID", complain.complainId);
                                                            Get.to(
                                                              () => AddComplain(
                                                                ComplainId: complain.complainId.toString(),
                                                                ComplainNo: complain.complainNo.toString(),
                                                                from: "Edit",
                                                              ),
                                                            );
                                                          },
                                                          icon: Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                  8,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .appColor,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    8,
                                                                  ),
                                                            ),
                                                            child: Icon(
                                                              Icons.edit_note_outlined,
                                                              color: AppColors.white,
                                                              size: Get.width / 18,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: Get.width / 44,
                                                      ),
                                                      if(GetStorage().read("UserType")== "1")
                                                      Tooltip(
                                                        message:
                                                            'Delete Complain Registration ',
                                                        child: IconButton(
                                                          onPressed: () {
                                                            Get.defaultDialog(
                                                              title:
                                                                  'Delete Complain Registration ',
                                                              titleStyle: TextStyle(
                                                                fontFamily:
                                                                    'roboto',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: AppColors
                                                                    .black,
                                                              ),
                                                              middleText:
                                                                  'Are you sure you want to delete Complain Registration'
                                                                  ' ${complain.complainNo}?',
                                                              middleTextStyle:
                                                                  TextStyle(
                                                                    fontFamily: 'roboto',
                                                                    fontSize: Get.width / 22,
                                                                  ),
                                                              backgroundColor: Colors.white,
                                                              radius: Get.width * 0.1,
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () {
                                                                    complainController.deleteComplainCAll(
                                                                      complain
                                                                          .complainId
                                                                          .toString(),
                                                                    );
                                                                    Get.back();
                                                                  },
                                                                  child: Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                      horizontal: Get.width * 0.05,
                                                                      vertical: Get.width * 0.025,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.appColor,
                                                                      borderRadius: BorderRadius.circular(8,),
                                                                    ),
                                                                    child: Text(
                                                                      'Yes',
                                                                      style: TextStyle(
                                                                        color: AppColors
                                                                            .white,
                                                                        fontFamily:
                                                                            'roboto',
                                                                        fontSize:
                                                                            Get.width /
                                                                            26,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),

                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Get.back(),
                                                                  child: Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          Get.width *
                                                                          0.05,
                                                                      vertical:
                                                                          Get.width *
                                                                          0.025,
                                                                    ),
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .grey,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    child: Text(
                                                                      'No',
                                                                      style: TextStyle(
                                                                        color: AppColors
                                                                            .white,
                                                                        fontFamily:
                                                                            'roboto',
                                                                        fontSize:
                                                                            Get.width /
                                                                            26,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                          icon: Container(
                                                            padding:
                                                                EdgeInsets.all(
                                                                  8,
                                                                ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  color: Colors
                                                                      .red,
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        8,
                                                                      ),
                                                                ),
                                                            child: Icon(
                                                              Icons
                                                                  .delete_outline,
                                                              color: AppColors
                                                                  .white,
                                                              size:
                                                                  Get.width /
                                                                  18,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                          );
                        }
                      }
                    }),
                  ),
                ],
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            child: Icon(Icons.add, color: AppColors.white),
            backgroundColor: AppColors.appColor,
            onPressed: () {
              Get.to(AddComplain(from: "Add"));
            },
          ),
        ),
      ),
    );
  }

  Widget buildStatus(String? status) {
    // Normalize string
    String s = status?.toLowerCase() ?? "";

    String text = "pending"; // default
    Color color = Colors.grey;

    switch (s) {
      case "0":
      case "pending":
        text = "Pending";
        color = Colors.redAccent;
        break;

      case "1":
      case "solve":
        text = "Solve";
        color = Colors.green;
        break;
      default:
        text = status?.toUpperCase() ?? "Pending";
        color = Colors.redAccent;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Get.width / 44,
        vertical: Get.width / 88,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "STATUS : ",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          Text(
            text, // Always CAPITAL TEXT
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Get.width/22),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(Get.width/22),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            complainController.getGetAllComplainRegistrationCall(value,
                widget.from == "dash" ? "${date}" : "","","",""
            );
          },
          decoration: InputDecoration(
            hintText: "Search ...",
            hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
            prefixIcon: Icon(Icons.search, color: AppColors.appColor, size: 26),
            // suffixIcon: IconButton(
            //   icon: Icon(Icons.clear, color: Colors.grey),
            //   onPressed: () {
            //     // Clear search
            //
            //   },
            // ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }
  void openUserAssignPopup() {
    complainController.assignDateController.text =
        DateFormat('dd/MM/yyyy hh:mm a').format(DateTime.now());

    Utils _utils = Utils();
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Get.width * 0.09),
        ),
        child: Container(
          padding: EdgeInsets.all(16),
          width: Get.width * 0.1,
          child: Obx(
            () => SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// TITLE
                  Text(
                    "User Assign",
                    style: TextStyle(
                      fontSize: Get.width * 0.06,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: Get.width / 55),

                  /// USER DROPDOWN
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Engineer Name"),
                  ),
                  SizedBox(height: Get.width / 55),

                  DropdownSearch<String>(
                    items: complainController.userList
                        .map((e) => e.data!.first.firstName ?? "")
                        .toList(),

                    selectedItem: complainController.selectedUser.value,

                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      constraints: BoxConstraints(maxHeight: Get.width / 2),
                    ),

                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: TextStyle(color: Colors.black, fontSize: 16),
                      dropdownSearchDecoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.all(Get.width / 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                      ),
                    ),

                    onChanged: (value) {
                      if (value == null) return;

                      var item = complainController.userList.firstWhere(
                        (e) => e.data!.first.firstName == value,
                      );

                      complainController.selectedUser.value = value;
                      complainController.currentAssignContactNo.value =
                          item.data!.first.mobileNo ?? "";
                      complainController.selectedUserID = item
                          .data!
                          .first
                          .userId
                          .toString();

                      print("Selected User: $value");
                      print(
                        "Selected UserID: ${complainController.selectedUserID}",
                      );
                    },
                  ),
                  SizedBox(height: Get.width / 55),
                  _utils.buildLabel("Assign Date"),
                  SizedBox(height: Get.width / 40),
                  _utils.buildTextField(
                    readOnly: true,
                    controller: complainController.assignDateController,
                    hintText: "DD/MM/YYYY",
                    // onTap: () async {
                    //   DateTime? picked = await showDatePicker(
                    //     context: context,
                    //     initialDate: DateTime.now(),
                    //     firstDate: DateTime(2000),
                    //     lastDate: DateTime(2100),
                    //   );
                    //   if (picked != null) {
                    //     complainController.assignDateController.text =
                    //         DateFormat('dd/MM/yyyy').format(picked);
                    //   }
                    // },
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );

                      if (pickedDate == null) return;

                      DateTime now = DateTime.now();

                      DateTime finalDateTime = DateTime(
                        pickedDate.year,
                        pickedDate.month,
                        pickedDate.day,
                        now.hour,
                        now.minute,
                      );

                      complainController.assignDateController.text =
                          DateFormat('dd/MM/yyyy hh:mm a').format(finalDateTime);
                    },

                  ),
                  SizedBox(height: Get.width / 55),

                  /// PACKAGE DROPDOWN
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Package Name"),
                  ),
                  SizedBox(height: Get.width / 55),

                  DropdownSearch<String>(
                    items: complainController.packageList
                        .map((e) => e.data!.first.packageName ?? "")
                        .toList(),

                    selectedItem: complainController.selectedPackage.value,

                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      constraints: BoxConstraints(maxHeight: Get.width / 2),
                    ),

                    dropdownDecoratorProps: DropDownDecoratorProps(
                      baseStyle: TextStyle(color: Colors.black, fontSize: 16),
                      dropdownSearchDecoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.all(Get.width / 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                      ),
                    ),

                    onChanged: (value) {
                      if (value == null) return;

                      var item = complainController.packageList.firstWhere(
                        (e) => e.data!.first.packageName == value,
                      );

                      complainController.selectedPackage.value = value;
                      complainController.selectedPackageID = item
                          .data!
                          .first
                          .packageId
                          .toString();

                      complainController.packageChargesController.text = item
                          .data!
                          .first
                          .charges
                          .toString();

                      print("Selected Package: $value");
                      print(
                        "Selected PackageID: ${complainController.selectedPackageID}",
                      );
                    },
                  ),
                  SizedBox(height: Get.width / 55),

                  /// PACKAGE CHARGES
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Package Charges"),
                  ),
                  SizedBox(height: Get.width / 55),
                  TextField(
                    controller: complainController.packageChargesController,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                  ),
                  SizedBox(height: Get.width / 55),

                  /// REMARKS
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Remarks"),
                  ),
                  SizedBox(height: Get.width / 55),
                  TextField(
                    controller: complainController.remarksChargesController,
                    maxLines: 2,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                  ),
                  SizedBox(height: Get.width / 55),

                  /// BUTTONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text("Close"),
                      ),
                      SizedBox(width: 10),
                      ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            AppColors.appColor,
                          ),
                        ),
                        onPressed: () {
                          // Get.back();
                          if (complainController.selectedUserID == null ||
                              complainController.selectedUserID.toString().isEmpty) {
                            Get.snackbar("Error", "Please select User",
                                backgroundColor: Colors.red,
                                colorText: Colors.white
                            );
                            return;
                          }

                          if (complainController.selectedPackageID == null ||
                              complainController.selectedPackageID.toString().isEmpty) {
                            Get.snackbar(
                                "Error", "Please select Package",
                              backgroundColor: Colors.red,
                               colorText: Colors.white
                            );
                            return;
                          }
                          //
                          // if (complainController.assignDateController.text.isEmpty) {
                          //   Get.snackbar("Error", "Please select Assign Date");
                          //   return;
                          // }
                          complainController.addAssignCall(
                            complainController.currentComplainId.value,//GetStorage().read("ComplaiID").toString(), //complainController.currentComplainId.toString(),
                            complainController.selectedUserID.toString(),
                            complainController.assignDateController.text,
                            complainController.remarksChargesController.text,
                            complainController.selectedPackageID.toString(),
                            complainController.packageChargesController.text,
                            "Add",
                          );


                        },
                        child: Text(
                          "Save",
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              "$label ",
              style: TextStyle(
                color: Colors.grey[700],
                fontWeight: FontWeight.w600,
                fontSize: 15.5,
              ),
            ),
          ),
          Expanded(
            flex:6 ,
            child: Text(
              " : ${value}",
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
                fontSize: 15.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
