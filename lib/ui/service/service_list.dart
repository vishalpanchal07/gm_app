import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/ui/service/service_pdf.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Charges_Controller.dart';
import '../../controller/complain_Controller.dart';
import 'package:get/get.dart';

import '../../controller/service_Charges_Controller.dart';
import '../../controller/service_registration_controller.dart';
import '../../model/getAllUser_Model.dart';
import '../dashboard/dashbaord_screen.dart';
import 'add_service.dart';
import 'service_Charger_Screen.dart';

class ServiceListScreen extends StatefulWidget {
  String? from;
  String? status;
  ServiceListScreen({super.key, this.from,this.status});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  ServiceRegistrationController serviceRegistrationController = Get.put(ServiceRegistrationController());
  ComplainController complainController = Get.put(ComplainController());
ServiceChargesController serviceChargesController = Get.put(ServiceChargesController());

  DateTime? Date;

  DateTime date = DateTime.now();
  @override
  void initState() {

    GetStorage().write("todayService", widget.from == "todayPendingService");
    GetStorage().write("todayServiceList", widget.from == "todayPendingService"?"${date}" : "");

    GetStorage().write("todaySolve", widget.from == "todaySolveService");

    // FIXED KEY (must match: "overDueDate")
    GetStorage().write("overDueDate", widget.from == "overdueService");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      complainController.assignDateController.text = DateFormat('dd/MM/yyyy',).format(DateTime.now());
      serviceRegistrationController.getGetAllServiceRegistrationCall(
          "",
          // widget.from == "todayPendingService" ? "${date}" : "",
          // "",
          // "",
          // widget.status ?? ""
      );
      // complainController.getUserCall();
      // serviceRegistrationController.getUserCall();
      // complainController.getPackageCall();
    });
    // TODO: implement initState
    super.initState();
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
              "Service Registration",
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
                      if (serviceRegistrationController.isLoading5.value ||
                          serviceRegistrationController.isLoading9.value ||
                          serviceRegistrationController.isLoading8.value
                      ) {
                        return displayLoader();
                      } else {
                        if (serviceRegistrationController
                            .getAllServiceRegistrationList
                            .isEmpty) {
                          return Center(
                            child: Text(
                              'No Service data found ',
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
                              itemCount: serviceRegistrationController
                                  .getAllServiceRegistrationList
                                  .length,
                              padding: EdgeInsets.only(
                                bottom: MediaQuery.sizeOf(context).width / 5,
                              ),
                              itemBuilder: (context, index) {
                                final expenseList = serviceRegistrationController
                                    .getAllServiceRegistrationList[index];

                                return Column(
                                  children: expenseList.data!.map((complain) {
                                    final String currentUserName =
                                        GetStorage().read("name")?.toString().trim() ?? "";

                                    //       // manager along person list → convert to List<String>
                                    // final List<String> managerAlongList =
                                    //     complain.person
                                    //         ?.split(',')
                                    //         .map((e) => e.trim())
                                    //         .toList() ??
                                    //         [];

                                         // 🔥 hide only if current user is IN managerAlongList
                                  //  final bool hideButton = managerAlongList.contains(currentUserName);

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
                                                      //       complain.serviceNo.toString() ?? "",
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
                                                            complain.serviceNo?.toString() ?? "",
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
                                                            Text(" ${complain.companyName ?? ''}",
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
                                                  _buildInfoRow(  "Serial No ", complain.serialNo ?? ''),
                                                  _buildInfoRow(  "Service Date  ", complain.serviceDate ?? ''),
                                                  _buildInfoRow(  "Customer Name  ", complain.serviceCustomerName ?? ''),
                                                  _buildInfoRow(  "Mobile No  ", complain.mobileNo ?? ''),
                                                  _buildInfoRow(  "Address  ", complain.address ?? ''),

                                                  Divider(),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [


                                                      // if (GetStorage().read("UserType") == "1")
                                                      //   ElevatedButton(
                                                      //     onPressed: () async {
                                                      //       GetStorage().write("ServiceAssignNo", complain.assignMobileNoName);
                                                      //       GetStorage().write("MangeAlong", complain.userName);
                                                      //
                                                      //       print("ServiceAssignNo: ${GetStorage().read("ServiceAssignNo")}");
                                                      //
                                                      //       serviceRegistrationController.currentComplainId.value = complain.serviceId.toString();
                                                      //      // serviceRegistrationController.currentAssignContactNo.value = complain.assignMobileNoName ?? "";
                                                      //
                                                      //       serviceRegistrationController.currentContactNo.value = complain.contactNo ?? "";
                                                      //       if ((complain.serviceId ?? 0) > 0) {
                                                      //         ///  RE-ASSIGN → load existing assign data
                                                      //         await serviceRegistrationController.viewAssignDataCall(
                                                      //           complain.serviceId.toString(),
                                                      //         );
                                                      //       } else {
                                                      //         ///  ASSIGN → clear assign form
                                                      //         serviceRegistrationController.clearAssignForm();
                                                      //       }
                                                      //       openUserAssignPopup();
                                                      //     },
                                                      //     child: Text(
                                                      //       (complain.assigneUserId ?? 0) > 0
                                                      //           ? "Re-Assign"
                                                      //           : "Assign",
                                                      //       style: TextStyle(
                                                      //         fontWeight:
                                                      //         FontWeight
                                                      //             .bold,
                                                      //       ),
                                                      //     ),
                                                      //   ),
                                                      //
                                                      // SizedBox(
                                                      //   height: Get.width / 44,
                                                      // ),
                                                      //
                                                      //
                                                      // SizedBox(width: Get.width / 44),

                                                      // hideButton ? const SizedBox.shrink()
                                                      // : (complain.workingStatus == null || complain.workingStatus == false)
                                                      // // START BUTTON - With confirmation dialog + active check
                                                      //  ? Tooltip(
                                                      //     message: 'Start Working',
                                                      //     child: IconButton(
                                                      //       onPressed: serviceRegistrationController.isLoading11.value
                                                      //           ? null
                                                      //           :() async {
                                                      //         // First: Check if any OTHER complaint is in progress (not solved)
                                                      //         bool hasActiveInProgress = false;
                                                      //         for (var wrapper in serviceRegistrationController.getAllServiceRegistrationList) {
                                                      //           if (wrapper.data != null) {
                                                      //             for (var c in wrapper.data!) {
                                                      //               if (c.workingStatus == true &&
                                                      //                   c.status != 4 &&  // Ignore solved complaints
                                                      //                   c.serviceId.toString() != complain.serviceId.toString()) {
                                                      //                 hasActiveInProgress = true;
                                                      //                 break;
                                                      //               }
                                                      //             }
                                                      //             if (hasActiveInProgress) break;
                                                      //           }
                                                      //         }
                                                      //
                                                      //         // If another is in progress → block with warning
                                                      //         if (hasActiveInProgress) {
                                                      //           Get.snackbar(
                                                      //             "Active Service",
                                                      //             "Another service is currently in progress. Please complete it first.",
                                                      //             backgroundColor: Colors.orange[700],
                                                      //             colorText: Colors.white,
                                                      //             icon: Icon(Icons.warning, color: Colors.white),
                                                      //             duration: Duration(seconds: 4),
                                                      //             snackPosition: SnackPosition.TOP,
                                                      //           );
                                                      //           return;
                                                      //         }
                                                      //
                                                      //         // Show confirmation dialog
                                                      //         bool? confirm = await Get.defaultDialog<bool>(
                                                      //           title: "Start Service",
                                                      //           titleStyle: TextStyle(
                                                      //             fontWeight: FontWeight.bold,
                                                      //             color: AppColors.black,
                                                      //             fontSize: Get.width / 22,
                                                      //           ),
                                                      //           middleText: "Are you sure you want to start working on this Service?\n\nService No: "
                                                      //               "${complain.serviceNo}\nCompany: ${complain.companyName}",
                                                      //           middleTextStyle: TextStyle(fontSize: Get.width / 24),
                                                      //           backgroundColor: Colors.white,
                                                      //           radius: 15,
                                                      //           barrierDismissible: false,
                                                      //           confirm: ElevatedButton(
                                                      //             style: ElevatedButton.styleFrom(backgroundColor: AppColors.appColor),
                                                      //             onPressed: () => Get.back(result: true),  // Yes
                                                      //             child: Text("Yes", style: TextStyle(color: Colors.white)),
                                                      //           ),
                                                      //           cancel: ElevatedButton(
                                                      //             style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                                                      //             onPressed: () => Get.back(result: false),  // No
                                                      //             child: Text("No", style: TextStyle(color: Colors.white)),
                                                      //           ),
                                                      //         );
                                                      //
                                                      //         // If user clicked "Yes"
                                                      //         if (confirm == true) {
                                                      //           await serviceRegistrationController.addWorkingStatusCall(
                                                      //             complain.serviceId.toString()
                                                      //           );
                                                      //         }
                                                      //         // If "No" or dismissed → do nothing
                                                      //       },
                                                      //       icon: Container(
                                                      //         padding: EdgeInsets.all(8),
                                                      //         decoration: BoxDecoration(
                                                      //           color: Colors.orange,
                                                      //           borderRadius: BorderRadius.circular(8),
                                                      //         ),
                                                      //         child: Icon(
                                                      //           Icons.play_arrow,
                                                      //           color: AppColors.white,
                                                      //           size: Get.width / 18,
                                                      //         ),
                                                      //       ),
                                                      //     ),
                                                      //   )
                                                      //
                                                      // // COMPLAIN CHARGES BUTTON - Keep your safe version with try-catch
                                                      //   :Tooltip(
                                                      //     message: 'Complain Charges',
                                                      //     child: IconButton(
                                                      //       onPressed: () async {
                                                      //         try {
                                                      //           // === IMPORTANT FIX: Delete old controller if exists, then create fresh one ===
                                                      //           if (Get.isRegistered<ServiceChargesController>()) {
                                                      //             await Get.delete<ServiceChargesController>(force: true);
                                                      //           }
                                                      //
                                                      //           // Create a new fresh controller
                                                      //           final chargesCtrl = Get.put(ServiceChargesController());  // ← use this everywhere
                                                      //
                                                      //           chargesCtrl.resetForm();
                                                      //           GetStorage().write("ComplainID", complain.serviceId);
                                                      //           chargesCtrl.currentComplainNo.value = complain.serviceNo.toString();
                                                      //           chargesCtrl.currentContactNo.value = complain.contactNo.toString();
                                                      //           await chargesCtrl.viewSolveDataCall(complain.serviceId.toString(),);
                                                      //
                                                      //           bool hasExistingData = chargesCtrl.getSolveByID.isNotEmpty;
                                                      //
                                                      //           Get.to(() => ServiceChargerScreen(
                                                      //             from: hasExistingData ? "Edit" : "Add",
                                                      //             ComplainId: complain.serviceId.toString(),
                                                      //             // Status: complain.status.toString(),
                                                      //             // mangersLongPerson: complain.person.toString(),
                                                      //             // totalLifts: complain.totalLifts.toString(),
                                                      //           ));
                                                      //         } catch (e) {
                                                      //           Get.snackbar(
                                                      //             "Error",
                                                      //             "Failed to load charges data",
                                                      //             backgroundColor: Colors.red,
                                                      //             colorText: Colors.white,
                                                      //           );
                                                      //         }
                                                      //       },
                                                      //       icon: Container(
                                                      //         padding: EdgeInsets.all(8),
                                                      //         decoration: BoxDecoration(
                                                      //           color: AppColors.yellow,
                                                      //           borderRadius: BorderRadius.circular(8),
                                                      //         ),
                                                      //         child: Icon(
                                                      //           Icons.person,
                                                      //           color: AppColors.white,
                                                      //           size: Get.width / 18,
                                                      //         ),
                                                      //       ),
                                                      //     ),
                                                      //   ),
                                                      IconButton(
                                                        onPressed: () {
                                                          showQRCodeDialog(
                                                            serialNo: complain.serialNo ?? "",
                                                            serviceId: complain.serviceId.toString(),
                                                          );
                                                        },
                                                        icon: Container(
                                                          padding: EdgeInsets.all(8),
                                                          decoration: BoxDecoration(
                                                            color: Colors.teal,
                                                            borderRadius: BorderRadius.circular(8),
                                                          ),
                                                          child: Icon(Icons.qr_code, color: Colors.white, size: Get.width / 18),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: Get.width / 44,
                                                      ),
                                                      Tooltip(
                                                        message:
                                                        'Edit Service ',
                                                        child: IconButton(
                                                          onPressed: () {
                                                            GetStorage().write("ComplaiID", complain.serviceId);

                                                            Get.to(() => AddService(
                                                                serviceId: complain.serviceId.toString(),
                                                                serviceNo: complain.serviceNo.toString(),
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
                                                      SizedBox(height: Get.width / 44,),
                                                     if(GetStorage().read("UserType")== "1")
                                                        Tooltip(
                                                          message:
                                                          'Delete Service Registration ',
                                                          child: IconButton(
                                                            onPressed: () {
                                                              Get.defaultDialog(
                                                                title:
                                                                'Delete Service Registration ',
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
                                                                'Are you sure you want to delete Service Registration'
                                                                    ' ${complain.serviceNo}?',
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
                                                                      serviceRegistrationController.deleteServiceCAll(
                                                                        complain
                                                                            .serviceId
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
                                                              padding: EdgeInsets.all(8,),
                                                              decoration: BoxDecoration(
                                                                color: Colors.red,
                                                                borderRadius:
                                                                BorderRadius.circular(8,),
                                                              ),
                                                              child: Icon(
                                                                Icons.delete_outline,
                                                                color: AppColors.white,
                                                                size: Get.width / 18,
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
              Get.to(AddService(from: "Add"));
            },
          ),
        ),
      ),
    );
  }

  Widget buildStatus(String? status) {
    // Normalize string
    String s = status?.toLowerCase() ?? "";

    String text = "planned"; // default
    Color color = Colors.grey;

    switch (s) {
      case "1":
      case "planned":
        text = "Planned";
        color = Colors.redAccent;
        break;

      case "2":
      case "assigned":
        text = "Assigned";
        color = Colors.indigoAccent;
        break;
      case "3":
      case "inProgress":
        text = "InProgress";
        color = Colors.orange;
        break;
      case "4":
      case "done":
        text = "Done";
        color = Colors.green;
        break;
      case "5":
      case "closed":
        text = "Closed";
        color = Colors.black87;
        break;
      default:
        text = status?.toUpperCase() ?? "Planned";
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
  Widget buildPriority(String? priority) {
    // Normalize string
    String s = priority?.toLowerCase() ?? "";

    String text = "low"; // default
    Color color = Colors.grey;

    switch (s) {
      case "1":
      case "low":
        text = "Low";
        color = Colors.redAccent;
        break;

      case "2":
      case "medium":
        text = "Medium";
        color = Colors.indigoAccent;
        break;
      case "3":
      case "high":
        text = "High";
        color = Colors.orange;
        break;
      case "4":
      case "emergency":
        text = "Emergency";
        color = Colors.green;
        break;
      default:
        text = priority?.toUpperCase() ?? "low";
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
            "Priority : ",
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
            serviceRegistrationController.getGetAllServiceRegistrationCall(
                value,
                // widget.from == "todayPendingService" ? "${date}" : "",
                // "",
                // "",
                // ""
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

                    selectedItem: serviceRegistrationController.selectedUser.value,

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

                      serviceRegistrationController.selectedUser.value = value;
                      serviceRegistrationController.selectedUserID = item
                          .data!
                          .first
                          .userId
                          .toString();

                      print("Selected User: $value");
                      serviceRegistrationController.currentAssignContactNo.value = item.data!.first.mobileNo ?? "";
                      print("Selected UserID: ${serviceRegistrationController.selectedUserID}",);
                      print("Selected UserID currentAssignContactNo: ${  serviceRegistrationController.currentAssignContactNo.value}",);
                    },
                  ),
                  SizedBox(height: Get.width / 55),

                  /// USER DROPDOWN
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Manager along person"),
                  ),
                  SizedBox(height: Get.width / 55),
                    // DropdownSearch<UserData>.multiSelection(
                    //   items: complainController.userList
                    //       .expand((e) => e.data!)
                    //       .toList(),
                    //
                    //   itemAsString: (u) => u.userName ?? "",
                    //
                    //   selectedItems:
                    //   serviceRegistrationController.selectedMangerUsers,
                    //   compareFn: (a, b) => a.userId == b.userId,
                    //   popupProps: PopupPropsMultiSelection.menu(
                    //     showSearchBox: true,
                    //   ),
                    //
                    //   onChanged: (users) {
                    //     serviceRegistrationController.onManagersSelected(users);
                    //   },
                    // ),

                  DropdownSearch<String>.multiSelection(
                    items: serviceRegistrationController.userList
                        .expand((e) => e.data !)
                        .map((u) => u.userName ?? "")
                        .toList(),


                    selectedItems: serviceRegistrationController.selectedMangerLongPersonList,

                    popupProps: PopupPropsMultiSelection.menu(
                      constraints:  BoxConstraints(
                          maxHeight: Get.width/1.2
                      ),
                      showSearchBox: true,
                    ),

                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.all(Get.width / 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Get.width / 28),
                        ),
                      ),
                    ),

                    // ⭐ HINT WHEN NOTHING SELECTED
                    dropdownBuilder: (context, selectedItems) {
                      if (selectedItems.isEmpty) {
                        return Text(
                          "Manager along person",
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                        );
                      }
                      return Text(
                        selectedItems.join(", "),
                        style: TextStyle(fontSize: 16),
                      );
                    },

                    onChanged: (values) {
                      // serviceRegistrationController.selectedMangerLongPersonIDList =
                      //     values.map((e) => e.!).toList();
                      serviceRegistrationController.onMultiMangerLongPersonSelected(values);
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

                    selectedItem: serviceRegistrationController.selectedPackage.value,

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

                      serviceRegistrationController.selectedPackage.value = value;
                      serviceRegistrationController.selectedPackageID = item
                          .data!
                          .first
                          .packageId
                          .toString();

                      serviceRegistrationController.packageChargesController.text = item
                          .data!
                          .first
                          .charges
                          .toString();

                      print("Selected Package: $value");
                      print(
                        "Selected PackageID: ${serviceRegistrationController.selectedPackageID}",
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
                    controller: serviceRegistrationController.packageChargesController,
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
                    controller: serviceRegistrationController.remarksChargesController,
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
                        // onPressed: () {
                        //   // Get.back();
                        //   // final managersLongPersonID =
                        //   // serviceRegistrationController.selectedMangerUserIds.join(",");
                        //   //
                        //   // /// Names → display / API
                        //   // final managersLongPerson =
                        //   // serviceRegistrationController.selectedMangerUsers
                        //   //     .map((e) => e.userName ?? "")
                        //   //     .join(",");
                        //    String managersLongPersonID = serviceRegistrationController.selectedMangerLongPersonIDList.join(",");
                        //   print("managersLongPersonID: $managersLongPersonID");
                        //    String managersLongPerson = serviceRegistrationController.selectedMangerLongPersonList.join(",");
                        //   serviceRegistrationController.addAssignCall(
                        //     serviceRegistrationController.currentComplainId.value,//GetStorage().read("ComplaiID").toString(), //complainController.currentComplainId.toString(),
                        //     serviceRegistrationController.selectedUserID.toString(),
                        //     serviceRegistrationController.assignDateController.text,
                        //     serviceRegistrationController.remarksChargesController.text,
                        //     serviceRegistrationController.selectedPackageID.toString(),
                        //     serviceRegistrationController.packageChargesController.text,
                        //     managersLongPersonID,
                        //     managersLongPerson,
                        //     "Add",
                        //   );
                        //    serviceRegistrationController.getGetAllServiceRegistrationCall(
                        //        "",
                        //        widget.from == "todayPendingService" ? "${date}" : "",
                        //        "",
                        //        "",
                        //        widget.status ?? ""
                        //    );
                        // },
                        onPressed: () async {
                          String managersLongPersonID = serviceRegistrationController.selectedMangerLongPersonIDList.join(",");
                          String managersLongPerson = serviceRegistrationController.selectedMangerLongPersonList.join(",");

                           serviceRegistrationController.addAssignCall(
                            serviceRegistrationController.currentComplainId.value,
                            serviceRegistrationController.selectedUserID.toString(),
                            serviceRegistrationController.assignDateController.text,
                            serviceRegistrationController.remarksChargesController.text,
                            serviceRegistrationController.selectedPackageID.toString(),
                            serviceRegistrationController.packageChargesController.text,
                            managersLongPersonID,
                            managersLongPerson,
                            "Add",
                          );

                          // Refresh list
                          serviceRegistrationController.getGetAllServiceRegistrationCall(
                              "",
                              // widget.from == "todayPendingService" ? "${date}" : "",
                              // "",
                              // "",
                              // widget.status ?? ""
                          );

                          // Close the dialog
                          Get.back(); // ✅ This will return to the previous screen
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
  Future<void> showQRCodeDialog({
    required String serialNo,
    required String serviceId,
  }) async {
    final String qrUrl =
        "https://gment.bssoftcrm.com/ComplainMasters/QrCodeThroughComplain"
        "?serialNo=$serialNo&serviceId=$serviceId";
    print("qrUrl==>${qrUrl}");

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("QR Code",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text("Serial No: $serialNo",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              SizedBox(height: 20),

              // ── QR Image ──
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: QrImageView(
                  data: qrUrl,
                  version: QrVersions.auto,
                  size: 220,
                  errorCorrectionLevel: QrErrorCorrectLevel.Q,
                  backgroundColor: Colors.white,
                ),
              ),
              SizedBox(height: 20),

              // ── Download Button ──
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF28a745),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () async {
                    try {
                      final qrPainter = QrPainter(
                        data: qrUrl,
                        version: QrVersions.auto,
                        errorCorrectionLevel: QrErrorCorrectLevel.Q,
                        color: Color(0xFF000000),
                        emptyColor: Color(0xFFFFFFFF),
                      );
                      final imageBytes =
                      await qrPainter.toImageData(500);
                      if (imageBytes == null) return;

                      final tempDir = await getTemporaryDirectory();
                      final file =
                      File('${tempDir.path}/QR_$serialNo.png');
                      await file.writeAsBytes(
                          imageBytes.buffer.asUint8List());

                      await Share.shareXFiles(
                        [XFile(file.path)],
                        text: 'QR Code - Serial No: $serialNo',
                      );
                    } catch (e) {
                      Get.snackbar("Error", "Failed: $e",
                          backgroundColor: Colors.red,
                          colorText: Colors.white);
                    }
                  },
                  icon: Icon(Icons.download, color: Colors.white),
                  label: Text("Download QR",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                ),
              ),
              TextButton(
                onPressed: () => Get.back(),
                child: Text("Close"),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

}
