import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';
import 'package:badges/badges.dart' as badges;

import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Charges_Controller.dart';
import '../../controller/complain_Controller.dart';
import '../../model/add_Solve_Custom_Model.dart';

class complain_Charges_Screen extends StatefulWidget {
  final String? from;
  final String? ComplainId;
  final String? ComplainNo;
  final String? Status;

  const complain_Charges_Screen({
    super.key,
    this.from,
    this.ComplainId,
    this.ComplainNo,
    this.Status,
  });

  @override
  State<complain_Charges_Screen> createState() =>
      _complain_Charges_ScreenState();
}

class _complain_Charges_ScreenState extends State<complain_Charges_Screen> {
  // ComplainChargesController controller = Get.put(ComplainChargesController());
  // ComplainController complainController = Get.put(ComplainController());
  late ComplainChargesController controller;
  late ComplainController complainController;
  TextEditingController userNameController = TextEditingController();
  RxString userType = "".obs;
  final Utils _utils = Utils();

  @override
  void initState() {
    super.initState();
    // controller.viewSolveDataCall(widget.ComplainId.toString());
    controller = Get.find<ComplainChargesController>();
    complainController = Get.find<ComplainController>();

    controller.getItemCall(); // Load items on start
    userNameController.text = GetStorage().read("name");
    userType.value = GetStorage().read("UserType") ?? "0";
    controller.solveDateController.text = DateFormat(
      'dd/MM/yyyy hh:mm a',
    ).format(DateTime.now());
  }

  pickImage() async {
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 300,
      maxHeight: 300,
    );
    if (pickedFile != null) {
      controller.selectedFile = File(pickedFile.path);  // ← Change to selectedFile
      setState(() {});
      print("Complain image (camera) ---> ${controller.selectedFile}");
    }
  }

  Future pickImageFromGallery() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(() => controller.selectedFile = imageTemp);  // ← Change to selectedFile
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  showBottomSheet() {
    Get.bottomSheet(
      Container(
        height: Get.width / 4,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () {
                pickImage();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text(
                    'Camera',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                pickImageFromGallery();
                Get.back();
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library,
                    color: AppColors.appColor,
                    size: Get.width / AppFontsSize.ImageSize,
                  ),
                  Text(
                    'Gallery',
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: Get.width / AppFontsSize.appRegularTextSize,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void DeleteItemDialog() {
    Get.defaultDialog(
      title: "Delete Solve Complain Image",
      middleText: "Are you sure you want to delete this Solve Complain Image?",
      actions: [
        Container(
          width: Get.width / 5,
          height: Get.width / 10,
          decoration: BoxDecoration(
            color: AppColors.appColor,
            borderRadius: BorderRadius.circular(Get.width / 30),
          ),
          child: TextButton(
            onPressed: () async {
              Get.back();
            },
            child: Text(
              "No",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: Get.width / AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),
        Container(
          width: Get.width / 5,
          height: Get.width / 10,
          decoration: BoxDecoration(
            color: AppColors.appColor,
            borderRadius: BorderRadius.circular(Get.width / 30),
          ),
          child: TextButton(
            onPressed: () {
              setState(() {
                if (controller.selectedFile1 == null) {
                  controller.image1.value = "";

                  print("Image1 + ${controller.image1}");
                } else {
                  controller.image.value = "";
                  controller.selectedFile1 = null;
                }

                Navigator.pop(context);
              });
            },
            child: Text(
              "Yes",
              style: TextStyle(
                color: AppColors.white,
                fontFamily: "roboto",
                fontSize: Get.width / AppFontsSize.appRegularTextSize,
              ),
            ),
          ),
        ),
      ],
    );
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
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text(
            'Complain Charges',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: "roboto",
              fontWeight: FontWeight.bold,
            ),
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Stack(
          children: [
            Obx(
              () => controller.isLoading3.value
                  ? displayLoader()
                  : SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: Get.width / 20,
                        vertical: Get.width / 28,
                      ),
                      child: Column(
                        children: [
                          complainChargesView(),
                          SizedBox(height: Get.width / 10),
                          // SUBMIT BUTTON
                          // if(widget.Status == 0)
                          // SizedBox(
                          //   width: double.infinity,
                          //   height: Get.width / 7,
                          //   child: ElevatedButton(
                          //     style: ElevatedButton.styleFrom(
                          //       backgroundColor: AppColors.appColor,
                          //       shape: RoundedRectangleBorder(
                          //         borderRadius: BorderRadius.circular(12),
                          //       ),
                          //       elevation: 5,
                          //     ),
                          //     onPressed: _submitData,
                          //     child: Text(
                          //       widget.from == "Add" ? "SUBMIT" : "UPDATE",
                          //       style: TextStyle(
                          //         color: Colors.white,
                          //         fontWeight: FontWeight.bold,
                          //         fontSize: Get.width / 19,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SUBMIT / UPDATE BUTTON - ONLY SHOW IF NOT SOLVED
                          if (widget.Status != "1")  // ← Hide when status is 1 (Solved)
                            SizedBox(
                              width: double.infinity,
                              height: Get.width / 7,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.appColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 5,
                                ),
                                onPressed:() {
                                  _submitData();
                                },
                                child: Text(
                                  widget.from == "Add" ? "SUBMIT" : "UPDATE",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: Get.width / 19,
                                  ),
                                ),
                              ),
                            ),

// Optional: Show a message when already solved
                          if (widget.Status == "1")
                            Center(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.green),
                                ),
                                child: Text(
                                  "This complaint is already SOLVED.\nIf you want to make any changes, please contact the Admin.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: Get.width / 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green[800],
                                  ),
                                ),
                              ),
                            ),

                          SizedBox(height: Get.width / 10),
                          SizedBox(height: Get.width / 10),
                        ],
                      ),
                    ),
            ),
            Obx(
              () => controller.isLoading3.value
                  ? displayLoader()
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }

  Widget complainChargesView() {
    return Container(
      padding: EdgeInsets.all(Get.width / 20),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Solve Date

          _utils.buildLabel("Engineer Name"),
          SizedBox(height: 8),

          Obx(() {
            if (userType.value == "1") {
              return DropdownSearch<String>(
                items: complainController.userList
                    .expand((e) => e.data!)
                    .map((e) => e.firstName ?? "")
                    .toList(),

                selectedItem: controller.selectedUser.value,

                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  constraints: BoxConstraints(maxHeight: Get.width / 2),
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

                onChanged: (value) {
                  if (value == null) return;

                  var item = complainController.userList
                      .expand((e) => e.data ?? [])
                      .firstWhere((e) => e.firstName == value);

                  controller.selectedUser.value = value;
                  controller.selectedUserID = item.userId.toString();
                },
              );
            } else {
              return _utils.buildTextField(
                controller: userNameController,
                hintText: "Engineer Name",
                readOnly: true,
              );
            }
          }),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Solve Date"),
          SizedBox(height: Get.width / 40),
          _utils.buildTextField(
            readOnly: true,
            controller: controller.solveDateController,
            hintText: "Solve Date",
            // onTap: () async {
            //   DateTime? picked = await showDatePicker(
            //     context: context,
            //     initialDate: DateTime.now(),
            //     firstDate: DateTime(2000),
            //     lastDate: DateTime(2100),
            //   );
            //   if (picked != null) {
            //     controller.solveDateController.text = DateFormat(
            //       'dd/MM/yyyy',
            //     ).format(picked);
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

              DateTime finalDateTime = DateTime(
                pickedDate.year,
                pickedDate.month,
                pickedDate.day,
                DateTime.now().hour,
                DateTime.now().minute,
              );

              controller.solveDateController.text =
                  DateFormat('dd/MM/yyyy hh:mm a').format(finalDateTime);
            },

          ),

          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Item Name"),
          SizedBox(height: 8),
          Obx(
            () => controller.isLoading3.value && controller.itemModel.isEmpty
                ? Center(child: CircularProgressIndicator())
                : DropdownSearch<String>(
                    items: controller.itemModel
                        .map((e) => e.data?.first.itemName ?? "")
                        .toList(),
                    popupProps: PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: Get.width / 2),
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: "Search Item...",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    dropdownDecoratorProps: const DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        hintText: "Select Item",
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                    onChanged: (String? value) {
                      if (value != null) {
                        var selectedItem = controller.itemModel.firstWhere(
                          (e) => e.data!.first.itemName == value,
                        );
                        controller.selectedItem.value = value;
                        controller.selectedItemID.value = selectedItem
                            .data!
                            .first
                            .itemID
                            .toString(); // ← CHANGE HERE IF FIELD NAME IS DIFFERENT

                        // Reset brand and rate
                        controller.selectedBrand.value = "";
                        controller.selectedBrandID.value = "";
                        controller.rateController.clear();
                        controller.calculateAmount();

                        // Load brands
                        controller.getBrandCall(
                          controller.selectedItemID.value,
                        );
                      }
                    },
                    selectedItem: controller.selectedItem.value.isEmpty
                        ? null
                        : controller.selectedItem.value,
                  ),
          ),
          // Brand Name Dropdown
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Brand Name"),
          SizedBox(height: Get.width / 20),
          Obx(() {
            if (controller.selectedItemID.value.isEmpty) {
              return Text(
                "Please select an item first",
                style: TextStyle(color: Colors.grey),
              );
            }
            if (controller.isLoading3.value) {
              return Center(child: CircularProgressIndicator());
            }
            if (controller.brandModel.isEmpty) {
              return Text(
                "No brands found",
                style: TextStyle(color: Colors.orange),
              );
            }

            return DropdownSearch<String>(
              items: controller.brandModel
                  .map((e) => e.data?.first.brandName ?? "")
                  .toList(),
              popupProps: PopupProps.menu(
                showSearchBox: true,
                constraints: BoxConstraints(maxHeight: Get.width / 2),
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    hintText: "Search Brand...",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                dropdownSearchDecoration: InputDecoration(
                  hintText: "Select Brand",
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
              onChanged: (String? value) {
                if (value != null) {
                  var selectedBrand = controller.brandModel.firstWhere(
                    (e) => e.data!.first.brandName == value,
                  );

                  controller.selectedBrand.value = value;
                  controller.selectedBrandID.value = selectedBrand
                      .data!
                      .first
                      .brandId
                      .toString(); // ← Adjust if field is brandId

                  // AUTO FILL RATE
                  double rate =
                      selectedBrand.data!.first.rate ??
                      0.0; // ← Common names: Rate, rate, Price, MRP
                  controller.rateController.text = rate.toStringAsFixed(2);

                  controller.calculateAmount(); // Update amount live
                }
              },
              selectedItem: controller.selectedBrand.value.isEmpty
                  ? null
                  : controller.selectedBrand.value,
            );
          }),
          // Quantity
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Quantity"),
          SizedBox(height: 8),
          _utils.buildTextField(
            controller: controller.quantityController,
            hintText: "Quantity",
            keyboardType: TextInputType.number,
            onChanged: (_) => controller.calculateAmount(),
          ),
          // Rate
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Rate"),
          SizedBox(height: 8),
          _utils.buildTextField(
            controller: controller.rateController,
            hintText: "Rate",
            keyboardType: TextInputType.number,
            onChanged: (_) => controller.calculateAmount(),
          ),
          // Discount (+/-)
          SizedBox(height: Get.width / 20),
          Row(
            children: [
              _utils.buildLabel("Discount"),
              SizedBox(width: Get.width / 22),
              Obx(
                () => Container(
                  width: Get.width / 4,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: DropdownButton<String>(
                    value: controller.discountSign.value.isEmpty
                        ? null
                        : controller.discountSign.value,
                    hint: Text("Select"),
                    isExpanded: true,
                    underline: SizedBox(),
                    items: [
                      DropdownMenuItem(
                        value: "+",
                        child: Text(
                          "+",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DropdownMenuItem(
                        value: "-",
                        child: Text(
                          "-",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        controller.discountSign.value = val;
                        controller.calculateAmount();
                      }
                    },
                  ),
                ),
              ),
              SizedBox(width: Get.width / 22),
              Expanded(
                child: Obx(
                  () => controller.discountSign.value.isEmpty
                      ? SizedBox()
                      : _utils.buildTextField(
                          controller: controller.discController,
                          hintText: "0.00",
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (_) => controller.calculateAmount(),
                        ),
                ),
              ),
            ],
          ),
          // Amount (Auto)
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Amount"),
          SizedBox(height: Get.width / 20),
          _utils.buildTextField(
            readOnly: true,
            controller: controller.amountController,
            hintText: "Amount",
          ),
          SizedBox(height: Get.width / 15),
          Obx(
            () => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.appColor,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: controller.addOrUpdateItem,
                child: Text(
                  controller.isEditMode.value ? "Update Item" : "Add Item",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Get.width / 15),
          Text(
            "Added Items",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: Get.width / 15),
          Obx(
            () => controller.itemList.isEmpty
                ? const Center(
                    child: Text(
                      "No items added yet",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(
                          label: Text(
                            "Sr",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Item",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Brand",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Qty",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Rate",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Disc",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "CGST",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "SGST",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Net",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Action",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      rows: controller.itemList
                          .map(
                            (e) => DataRow(
                              cells: [
                                DataCell(Text(e.srNo)),
                                DataCell(Text(e.itemName)),
                                DataCell(Text(e.brandName)),
                                DataCell(Text(e.qty.toString())),
                                DataCell(Text(e.rate.toStringAsFixed(2))),
                                DataCell(Text(e.discount.toStringAsFixed(2))),
                                DataCell(Text(e.cgst.toStringAsFixed(2))),
                                DataCell(Text(e.sgst.toStringAsFixed(2))),
                                DataCell(Text(e.netAmount.toStringAsFixed(2))),
                                DataCell(
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.edit,
                                          color: Colors.green,
                                        ),
                                        onPressed: () => controller.editItem(e),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () =>
                                            controller.deleteItem(e.srNo),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Remarks"),
          SizedBox(height: Get.width / 15),
          _utils.buildTextField(
            controller: controller.remarksController,
            hintText: "Remarks",
          ),
          SizedBox(height: Get.width / 15),
          // Center(
          //   child: Container(
          //     height: Get.width / 4,
          //     width: Get.width / 5,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(Get.width / 50),
          //       border: Border.all(color: AppColors.grey),
          //     ),
          //     child:
          //         controller.selectedFile != null ||
          //             controller.image.isNotEmpty
          //         ? badges.Badge(
          //             badgeStyle: badges.BadgeStyle(
          //               badgeColor: Colors.white,
          //               padding: EdgeInsets.all(Get.width / 100),
          //               borderRadius: BorderRadius.circular(4),
          //             ),
          //             badgeContent: GestureDetector(
          //               onTap: () {
          //                 DeleteItemDialog();
          //               },
          //               child: Icon(Icons.cancel),
          //             ),
          //             child: Container(
          //               height: Get.width / 4,
          //               width: Get.width / 4,
          //               child: controller.selectedFile != null
          //                   ? Image.file(
          //                       controller.selectedFile!,
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     )
          //                   : controller.image.isNotEmpty
          //                   ? Image.network(
          //                       controller.image.value,
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     )
          //                   : Image.asset(
          //                       'assets/images/placeholder.jpeg',
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     ),
          //             ),
          //           )
          //         : badges.Badge(
          //             badgeStyle: badges.BadgeStyle(
          //               badgeColor: Colors.white,
          //               padding: EdgeInsets.all(Get.width / 100),
          //               borderRadius: BorderRadius.circular(4),
          //             ),
          //             badgeContent: GestureDetector(
          //               onTap: () {
          //                 showBottomSheet();
          //               },
          //               child: Icon(Icons.camera_alt),
          //             ),
          //             child: Container(
          //               height: Get.width / 4,
          //               width: Get.width / 4,
          //               child: controller.selectedFile != null
          //                   ? Image.file(
          //                       controller.selectedFile!,
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     )
          //                   : controller.image1.isNotEmpty
          //                   ? Image.network(
          //                       controller.image.value,
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     )
          //                   : Image.asset(
          //                       'assets/images/placeholder.jpeg',
          //                       fit: BoxFit.cover,
          //                       width: Get.width,
          //                       height: Get.width,
          //                     ),
          //             ),
          //           ),
          //   ),
          // ),
          Center(
            child: Container(
              height: Get.width / 4,
              width: Get.width / 5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Get.width / 50),
                border: Border.all(color: AppColors.grey),
              ),
              child: Obx(() =>
              (controller.selectedFile != null || controller.image.isNotEmpty)
                  ? badges.Badge(
                badgeStyle: badges.BadgeStyle(
                  badgeColor: Colors.white,
                  padding: EdgeInsets.all(Get.width / 100),
                  borderRadius: BorderRadius.circular(4),
                ),
                badgeContent: GestureDetector(
                  onTap: () {
                    Get.defaultDialog(
                      title: "Delete Complain Image",
                      middleText: "Are you sure?",
                      textConfirm: "Yes",
                      textCancel: "No",
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        controller.selectedFile = null;
                        controller.image.value = "";
                        Get.back();
                      },
                    );
                  },
                  child: Icon(Icons.cancel, color: Colors.red),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Get.width / 50),
                  child: controller.selectedFile != null
                      ? Image.file(controller.selectedFile!, fit: BoxFit.cover)
                      : Image.network(
                    controller.image.value,
                    fit: BoxFit.cover,
                    loadingBuilder: (ctx, child, progress) =>
                    progress == null ? child : CircularProgressIndicator(),
                    errorBuilder: (ctx, err, st) => Image.asset(
                      'assets/images/placeholder.jpeg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              )
                  : badges.Badge(
                badgeStyle: badges.BadgeStyle(
                  badgeColor: Colors.white,
                  padding: EdgeInsets.all(Get.width / 100),
                  borderRadius: BorderRadius.circular(4),
                ),
                badgeContent: GestureDetector(
                  onTap: showBottomSheet,
                  child: Icon(Icons.camera_alt, color: AppColors.appColor),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(Get.width / 50),
                  child: Image.asset(
                    'assets/images/placeholder.jpeg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              ),
            ),
          ),
          SizedBox(height: Get.width / 15),
          Container(
            padding: EdgeInsets.all(Get.width / 20),
            decoration: BoxDecoration(
              color: AppColors.appColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _buildSummaryRow("Total", controller.totalAmount),
                _buildSummaryRow("CGST Amt", controller.cgstAmt),
                _buildSummaryRow("SGST Amt", controller.sgstAmt),
                _buildEditableSummary(
                  "Service Charge",
                  controller.serviceChargeController,
                ),
                _buildEditableSummary(
                  "Discount",
                  controller.discountController,
                ),
                _buildEditableSummary(
                  "Round Off",
                  controller.roundOffController,
                ),
                Divider(thickness: 1.5),
                _buildSummaryRow(
                  "Grand Total",
                  controller.grandTotal,
                  isBold: true,
                ),
                SizedBox(height: Get.width / 44),
                _buildEditableSummary(
                  "Received Amount",
                  controller.receivedAmountController,
                ),
                _buildSummaryRow(
                  "Remaining Amount",
                  controller.remainingAmount,
                  isBold: true,
                ),
              ],
            ),
          ),
          SizedBox(height: Get.width / 25),
          // ElevatedButton(
          //   onPressed: () async {
          //     controller.signatureBase64!.value = (await openSignaturePad(context))!;
          //     print("Signature captured$controller.signatureBase64");
          //     setState(() {});
          //     if (controller.signatureBase64 != null) {
          //       print("Signature captured");
          //     }
          //   },
          //   child: Text("Add Signature"),
          // ),
          ElevatedButton(
            onPressed: () async {
              String? rawBase64 = await openSignaturePad(context);
              if (rawBase64 != null && rawBase64.isNotEmpty) {
                // Add the proper data URL prefix if not already there
                String fullBase64 = rawBase64.startsWith('data:')
                    ? rawBase64
                    : "data:image/png;base64,$rawBase64";

                // Store for preview
                controller.signatureBase64!.value = fullBase64;

                // === CRITICAL: Convert base64 to File for upload ===
                Uint8List bytes = base64Decode(fullBase64.split(',').last);

                // Save to temporary directory
                final tempDir = await getTemporaryDirectory();
                final tempFile = File('${tempDir.path}/signature_${DateTime.now().millisecondsSinceEpoch}.png');
                await tempFile.writeAsBytes(bytes);

                // Assign to selectedFile1 so it gets uploaded
                controller.selectedFile1 = tempFile;

                setState(() {});  // Update UI to show preview
                print("Signature captured and converted to File: ${controller.selectedFile1?.path}");
              }
            },
            child: Text("Add Signature"),
          ),
          // if (controller.signatureBase64 != null &&
          //     controller.signatureBase64!.isNotEmpty)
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
          //           base64Decode(controller.signatureBase64!),
          //           height: Get.width / 2,
          //           fit: BoxFit.contain,
          //         ),
          //       ],
          //     ),
          //   ),
        /// VIEW MODE → URL IMAGE
        if (controller.image1.value != null &&
    controller.image1.value.isNotEmpty)
    Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Signature Preview",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: Get.width / 25),
          Image.network(
            controller.image1.value!,
            height: Get.width / 2,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Text("Signature not found"),
          ),
        ],
      ),
    ),

    /// ADD MODE → BASE64 IMAGE
    if (controller.signatureBase64 != null &&
        controller.signatureBase64!.isNotEmpty)
      // Container(
      //   padding:  EdgeInsets.all(8),
      //   decoration: BoxDecoration(
      //     border: Border.all(color: Colors.grey),
      //     borderRadius: BorderRadius.circular(8),
      //   ),
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //        Text(
      //         "Signature Preview",
      //         style: TextStyle(fontWeight: FontWeight.bold),
      //       ),
      //       SizedBox(height: Get.width / 25),
      //       Image.memory(
      //         base64Decode(
      //           controller.signatureBase64!.split(',').last,
      //         ),
      //         height: Get.width / 2,
      //         fit: BoxFit.contain,
      //       ),
      //     ],
      //   ),
      //
      //
      // )
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer Signature",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),

          // Show existing signature OR allow new one
          Obx(() {
            bool hasNewSig = controller.signatureBase64!.value.isNotEmpty;
            bool hasOldSig = controller.image1.isNotEmpty;

            if (hasNewSig || hasOldSig) {
              return Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Center(
                      child: hasNewSig
                          ? Image.memory(
                        base64Decode(controller.signatureBase64!.value.split(',').last),
                        height: Get.width * 0.6,
                        fit: BoxFit.contain,
                      )
                          : Image.network(
                        controller.image1.value,
                        height: Get.width * 0.6,
                        fit: BoxFit.contain,
                        loadingBuilder: (c, child, p) => p == null ? child : CircularProgressIndicator(),
                        errorBuilder: (c, e, s) => Text("Failed to load signature"),
                      ),
                    ),
                    SizedBox(height: 10),
                    if (hasNewSig)
                      Center(
                        child: TextButton(
                          onPressed: () => controller.signatureBase64!.value = "",
                          child: Text("Clear New Signature"),
                        ),
                      ),
                  ],
                ),
              );
            }

            // No signature yet → show button
            return Center(
              child: ElevatedButton(
                onPressed: () async {
                  String? base64 = await openSignaturePad(context);
                  if (base64 != null && base64.isNotEmpty) {
                    controller.signatureBase64!.value = "data:image/png;base64,$base64";
                  }
                },
                child: Text("Add Customer Signature"),
              ),
            );
          }),
        ],
      ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, RxDouble value, {bool isBold = false}) {
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(vertical: Get.width / 44),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: Get.width / 22,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value.value.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: Get.width / 22,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditableSummary(
    String label,
    TextEditingController textController,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Get.width / 44),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: Get.width / 22,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              width: Get.width / 4,
              child: TextField(
                controller: textController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: Get.width / 22,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: Get.width / 44,
                    vertical: Get.width / 33,
                  ),
                ),
                onChanged: (value) {
                  controller
                      .calculateSummary(); // ← Fixed: use controller instance
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SUBMIT TO API WITH CHILD ITEMS
  void _submitData() {
    // if (controller.itemList.isEmpty) {
    //   Get.snackbar(
    //     "Error",
    //     "Please add at least one item",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }
    if (controller.remarksController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please add remarks",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    List<Map<String, dynamic>> childItems = controller.itemList
        .map(
          (item) => {
            "ItemID": item.itemId,
            "BrandID": item.brandId,
            "Qty": item.qty,
            "Rate": item.rate,
            "Discount": item.discount,
            "Amount": item.amount,
            "CGST": item.cgst,
            "SGST": item.sgst,
            "IGST": item.igst,
            "NetAmount": item.netAmount,
          },
        )
        .toList();

    // String solveDateTime = "${controller.solveDateController.text} ${controller.solveTimeController?.text ?? ''}";
    String userIdToPass = GetStorage().read("UserType") == 1
        ? controller.selectedUserID.toString()
        : GetStorage().read("UserID").toString();

    // /// ✅ CREATE MODEL & PASS IMAGE + SIGN
    SolveAddModel solveAddModel = SolveAddModel(
      widget.ComplainId ?? "0",
      userIdToPass, //controller.selectedUserID.toString(),
      controller.solveDateController.text,
      controller.remarksController.text,
      controller.totalAmount.value.toStringAsFixed(2),
      controller.serviceCharge.value.toStringAsFixed(2),
      controller.discount.value.toStringAsFixed(2),
      "0", // roundOf flag if needed
      controller.roundOff.value.toStringAsFixed(2),
      controller.grandTotal.value.toStringAsFixed(2),
      controller.receivedAmount.value.toStringAsFixed(2),
      controller.remainingAmount.value.toStringAsFixed(2),
      childItems,

      /// 🔥 IMPORTANT PART
      controller.selectedFile, // IMAGE
      controller.selectedFile1, // SIGN
    );

    controller.addSolveCall(solveAddModel, widget.from ?? "Add");
    /// 🔥 STORE MODEL TEMP
    // controller.pendingSolveModel = solveAddModel;

    // /// 🔥 SEND OTP FIRST
    // controller.generatedOtp = controller.generateOtp();
    // controller.otpTime = DateTime.now();
    // print("generatedOtp OTP: ${controller.generatedOtp}");

    //  SmsService.sendSolveOtp(
    //   mobile: controller.currentContactNo.value,
    //   otp: controller.generatedOtp,
    // );

  //  controller.showOtpDialog();
    // controller.addSolveCall(
    //   widget.ComplainId ?? "0",
    //   userIdToPass, //controller.selectedUserID.toString(),
    //   controller.solveDateController.text,
    //   controller.remarksController.text,
    //   controller.totalAmount.value.toStringAsFixed(2),
    //   controller.serviceCharge.value.toStringAsFixed(2),
    //   controller.discount.value.toStringAsFixed(2),
    //   "0", // roundOf flag if needed
    //   controller.roundOff.value.toStringAsFixed(2),
    //   controller.grandTotal.value.toStringAsFixed(2),
    //   controller.receivedAmount.value.toStringAsFixed(2),
    //   controller.remainingAmount.value.toStringAsFixed(2),
    //   childItems,
    //   widget.from ?? "Add",
    // );
  }

  Future<String?> openSignaturePad(BuildContext context) async {
    final SignatureController controller = SignatureController(
      points: RxList(),
      penStrokeWidth: 2,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );

    return await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: Get.width / 25),
              Text(
                "Customer Signature",
                style: TextStyle(
                  fontSize: Get.width / 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: Get.width / 25),

              Signature(
                controller: controller,
                height: Get.width / 1,
                backgroundColor: Colors.grey.shade200,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => controller.clear(),
                    child: Text("Clear"),
                  ),
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.green),
                    ),
                    onPressed: () async {
                      if (controller.isNotEmpty) {
                        Uint8List? data = await controller.toPngBytes();
                        String base64 = base64Encode(data!);
                        Navigator.pop(context, base64);
                      }
                    },
                    child: Text(
                      "Save",
                      style: TextStyle(color: AppColors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Get.width / 25),
            ],
          ),
        );
      },
    );
  }
}
