import 'dart:async';
import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/ui/service/service_list.dart';
import 'package:intl/intl.dart';

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Controller.dart';
import 'package:get/get.dart';

import '../../controller/service_registration_controller.dart';

class AddService extends StatefulWidget {
  final String? from;
  final String? serviceId;
  final String? serviceNo;

  AddService({super.key, this.from, this.serviceId, this.serviceNo});

  @override
  State<AddService> createState() => _AddServiceState();
}

class _AddServiceState extends State<AddService> {
  ServiceRegistrationController serviceRegistrationController = Get.put(
    ServiceRegistrationController(),
  );
  ComplainController complainController = Get.put(ComplainController());
  Timer? _debounce;
  final Utils _utils = Utils();
  String? signatureBase64;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.from == "Edit") {
        serviceRegistrationController.getCityListData(
          "0",
        ); // ⭐ FIRST load complain types
        serviceRegistrationController.viewServiceRegistrationObsCall(
          widget.serviceId!,
        );
      } else {
        serviceRegistrationController.getCityListData("0");
        serviceRegistrationController.generateServiceNo().then((complainNo) {
          serviceRegistrationController.serviceNumberController.text =
              complainNo;
        });
        // complainController.getCompanyCall();
        // serviceRegistrationController.getServiceTypeCall();
         serviceRegistrationController.clearLead();
        serviceRegistrationController.serviceDateController.text = DateFormat(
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
            onPressed: () => Get.to(ServiceListScreen()),
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            widget.from == "Add"
                ? 'Add Service Registration'
                : 'Edit Service Registration',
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
                          SizedBox(height: Get.width / 5),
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
                           if (GetStorage().read("UserType") == "1" || widget.from == "Add")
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
        _utils.buildLabel("Service Number"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          readOnly: true,
          controller: serviceRegistrationController.serviceNumberController,
          hintText: "Service Number",
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Service Date"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          readOnly: true,
          controller: serviceRegistrationController.serviceDateController,
          hintText: "Service Date",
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
          //   serviceRegistrationController.serviceDateController.text =
          //       DateFormat('dd/MM/yyyy hh:mm a').format(finalDateTime);
          // },
        ),

        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Serial No"),
        SizedBox(height: Get.width / 40),

        // DropdownSearch<String>(
        //   selectedItem: serviceRegistrationController.selectedCompany.value,
        //
        //   asyncItems: (String filter) async {
        //     // ✅ If user didn't type anything
        //     if (filter.isEmpty) {
        //       await serviceRegistrationController.getSalesDataBySerialNoCall("");
        //       // or call another API like getAllSerials()
        //     } else {
        //       await serviceRegistrationController.getSalesDataBySerialNoCall(filter);
        //     }
        //
        //     return serviceRegistrationController.salesDataBySerialNoList
        //         .expand((e) => e.data!)
        //         .map((d) => d.companyName ?? "")
        //         .toList();
        //   },
        //
        //   popupProps: PopupProps.menu(
        //     showSearchBox: true,
        //     constraints: BoxConstraints(
        //       maxHeight: Get.width / 1.4,
        //     ),
        //   ),
        //
        //   dropdownDecoratorProps: DropDownDecoratorProps(
        //     dropdownSearchDecoration: InputDecoration(
        //       hintText: "Enter Serial No",
        //     ),
        //   ),
        // ),
        TextField(
          controller: serviceRegistrationController.serialNoController,
          decoration: InputDecoration(
            hintText: "Enter Serial No",
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.all(Get.width / 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Get.width / 28),
            ),
          ),

          onChanged: (value) {
            if (value.length >= 1) { // ✅ avoid API spam
              serviceRegistrationController.getSalesDataBySerialNoCall(value);
            }
          },
        ),
        // TextField(
        //   controller: serviceRegistrationController.serialNoController,
        //   decoration: InputDecoration(
        //     hintText: "Enter Serial No",
        //     filled: true,
        //     fillColor: Colors.white,
        //     contentPadding: EdgeInsets.all(Get.width / 20),
        //     border: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(Get.width / 28),
        //     ),
        //   ),
        //
        //   onChanged: (value) {
        //     if (_debounce?.isActive ?? false) _debounce!.cancel();
        //
        //     _debounce = Timer(const Duration(milliseconds: 100), () {
        //       if (value.trim().length >= 1) {
        //         serviceRegistrationController.getSalesDataBySerialNoCall(
        //           value.trim(),
        //         );
        //       }
        //     });
        //   },
        // ),
        // SizedBox(height: Get.width / 25),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Dealer Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.dealerNameController,
          hintText: "Dealer Name",
          readOnly: true,
        ),
        SizedBox(height: Get.width / 25),

        _utils.buildLabel("Warehouse"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.warehouseController,
          hintText: "Warehouse",
          readOnly: true,
        ),
        SizedBox(height: Get.width / 25),

        _utils.buildLabel("Item Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.itemNameController,
          hintText: "Item Name",
          readOnly: true,
        ),
        SizedBox(height: Get.width / 25),

        _utils.buildLabel("Brand Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.brandNameController,
          hintText: "Brand Name",
          readOnly: true,
        ),
        SizedBox(height: Get.width / 25),

        _utils.buildLabel("Dispatch Date"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.salesDateController,
          hintText: "Dispatch Date",
          readOnly: true,
        ),

        SizedBox(height: Get.width / 25),
        Center(child: Text(
            "Customer Details",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: Get.width / 20,
          ),
        )),
        Center(
          child: Container(
            height: Get.width/55,
            width: Get.width/2.5,
            color: Colors.blue,),
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Customer Name"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller:
              serviceRegistrationController.serviceCustomerNameController,
          hintText: "Customer Name",
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("City Name")],
        ),
        SizedBox(height: Get.width / 25),
        Row(
          children: [
            Expanded(
              child: DropdownSearch<String>(
                items: serviceRegistrationController.cityList
                    .expand((e) => e.data!)
                    .map((d) => d.cityName ?? "")
                    .toList(),

                selectedItem: serviceRegistrationController.selectedCity.value,

                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  constraints: BoxConstraints(maxHeight: Get.width / 1.4),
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

                onChanged: (val) {
                  final data = serviceRegistrationController.cityList
                      .expand((e) => e.data ?? [])
                      .firstWhere((d) => d.cityName == val);

                  serviceRegistrationController.selectedCity.value = val!;
                  serviceRegistrationController.selectedCityID = data.cityID;
                },
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Mobile No")],
        ),

        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          controller: serviceRegistrationController.mobileNoController,
          hintText: "Enter MobileNo",
          // onChanged: (val) {
          //   if (val.length == 10) {
          //     complainController.getGetAllComplainContactNoCall(val);
          //   }
          // },
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: Get.width / 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [_utils.buildLabel("Address")],
        ),
        SizedBox(height: Get.width / 25),
        _utils.buildTextField(
          controller: serviceRegistrationController.addressController,
          hintText: "Enter Address",
          // keyboardType: TextInputType.number,
        ),

        SizedBox(height: Get.width / 25),
        _utils.buildLabel("Pincode"),
        SizedBox(height: Get.width / 40),
        _utils.buildTextField(
          controller: serviceRegistrationController.pincodeController,
          hintText: "Pincode ",
        ),
      ],
    );
  }

  void saveComplain() {
    // if (serviceRegistrationController.selectedCompanyID!.isEmpty) {
    //   Get.snackbar(
    //     "Error",
    //     "Please  Select Company",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }
    // if (serviceRegistrationController.selectedServiceTypeIDList!.isEmpty) {
    //   Get.snackbar(
    //     "Error",
    //     "Please  Select ServiceType",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }

    if (serviceRegistrationController.serialNoController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Enter Serial No",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (serviceRegistrationController.serviceCustomerNameController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Enter Customer Name",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (serviceRegistrationController.selectedCity == "Select City") {
      Get.snackbar(
        "Error",
        "Please Select City",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (serviceRegistrationController.mobileNoController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Enter Mobile No",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    if (serviceRegistrationController.addressController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please Enter Address",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // String statusToSend =
    // (complainController.statusId.isEmpty)
    //     ? "0"
    //     : complainController.statusId;
    //
    // String serviceList = serviceRegistrationController.selectedServiceTypeList.join(",");
    // String serviceListID = serviceRegistrationController.selectedServiceTypeIDList.join(",");
    // print("Status ID ==> ${  statusToSend}");

    if (widget.from == "Edit") {
      serviceRegistrationController.editServiceCall(
        widget.serviceId.toString(),
        serviceRegistrationController.serviceNumberController.text,
        serviceRegistrationController.serviceDateController.text,
        serviceRegistrationController.compID,
        serviceRegistrationController.dealerID,
        serviceRegistrationController.addressController.text,
        serviceRegistrationController.pincodeController.text,
        serviceRegistrationController.mobileNoController.text,
        serviceRegistrationController
            .serviceCustomerNameController
            .text, //GetStorage().read("name").toString(),
        serviceRegistrationController.serialNoController.text,
        serviceRegistrationController.salesDateController.text,
        serviceRegistrationController.itemID,
        serviceRegistrationController.brandID,
        serviceRegistrationController.selectedCityID,
        "Edit", //
      );
    } else {
      serviceRegistrationController.addServiceCall(
        "0",
        serviceRegistrationController.serviceNumberController.text,
        serviceRegistrationController.serviceDateController.text,
        serviceRegistrationController.compID,
        serviceRegistrationController.dealerID,
        serviceRegistrationController.addressController.text,
        serviceRegistrationController.pincodeController.text,
        serviceRegistrationController.mobileNoController.text,
        serviceRegistrationController
            .serviceCustomerNameController
            .text, //GetStorage().read("name").toString(),
        serviceRegistrationController.serialNoController.text,
        serviceRegistrationController.salesDateController.text,
        serviceRegistrationController.itemID,
        serviceRegistrationController.brandID,
        serviceRegistrationController.selectedCityID,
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
}
