import 'dart:convert';
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:badges/badges.dart' as badges;
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/complain_Charges_Controller.dart';
import '../../controller/complain_Controller.dart';
import '../../controller/service_Charges_Controller.dart';
import 'package:get/get.dart';

import '../../model/service_solve_child_model.dart';


class ServiceChargerScreen extends StatefulWidget {
  final String? from;
  final String? ComplainId;
  final String? ComplainNo;
  final String? Status;
  final String? mangersLongPerson;
  final String? totalLifts;

  const ServiceChargerScreen({
    super.key,
    this.from,
    this.ComplainId,
    this.ComplainNo,
    this.Status,
    this.mangersLongPerson,
    this.totalLifts,
  });

  @override
  State<ServiceChargerScreen> createState() => _ServiceChargerScreenState();
}

class _ServiceChargerScreenState extends State<ServiceChargerScreen> {
  ServiceChargesController serviceChargesController = Get.put(
    ServiceChargesController(),
  );
  ComplainChargesController controller = Get.put(ComplainChargesController());
  ComplainController complainController = Get.put(ComplainController());
  TextEditingController userNameController = TextEditingController();
  TextEditingController mangersLongPersonController = TextEditingController();

  RxString userType = "".obs;
  final Utils _utils = Utils();

  @override
  void initState() {
    super.initState();
    // controller.viewSolveDataCall(widget.ComplainId.toString());
    controller.getItemCall(); // Load items on start
    userNameController.text = GetStorage().read("name");
    mangersLongPersonController.text = widget.mangersLongPerson ?? "";
    serviceChargesController.totalLiftsController.text = widget.totalLifts ?? "";
    userType.value = GetStorage().read("UserType") ?? "0";
    serviceChargesController.solveDateController.text = DateFormat(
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
      serviceChargesController.selectedFile = File(
        pickedFile.path,
      ); // ← Change to selectedFile
      setState(() {});
      print(
        "Service image (camera) ---> ${serviceChargesController.selectedFile}",
      );
    }
  }

  Future pickImageFromGallery() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(
        () => serviceChargesController.selectedFile = imageTemp,
      ); // ← Change to selectedFile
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
      title: "Delete Solve Service Image",
      middleText: "Are you sure you want to delete this Solve Service Image?",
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
            'Service Charges',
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
                          serviceChargesView(),
                          SizedBox(height: Get.width / 10),

                          if (widget.Status != "4") // ← Hide when status is 1 (Solved)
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
                                onPressed: () {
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
                          if (widget.Status == "4")
                            Center(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 24,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.green),
                                ),
                                child: Text(
                                  "This service is already SOLVED.\nIf you want to make any changes, please contact the Admin.",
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

  Widget serviceChargesView() {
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
          _utils.buildLabel("Solve Date"),
          SizedBox(height: Get.width / 40),
          _utils.buildTextField(
            readOnly: true,
            controller: serviceChargesController.solveDateController,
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

              serviceChargesController.solveDateController.text = DateFormat(
                'dd/MM/yyyy hh:mm a',
              ).format(finalDateTime);
            },
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Engineer Name"),
          SizedBox(height: 8),
          Obx(() {
            if (userType.value == "1") {
              return DropdownSearch<String>(
                items: complainController.userList
                    .expand((e) => e.data!)
                    .map((e) => e.firstName ?? "")
                    .toList(),

                selectedItem: serviceChargesController.selectedUser.value,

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

                  serviceChargesController.selectedUser.value = value;
                  serviceChargesController.selectedUserID = item.userId
                      .toString();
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
          _utils.buildLabel("Manager along person"),
          _utils.buildTextField(
            controller: mangersLongPersonController,
            hintText: "Manager along person",
            readOnly: true,
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Total Lifts"),
          _utils.buildTextField(
            controller: serviceChargesController.totalLiftsController,
            hintText: "Total Lifts",
            readOnly: true,
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Done Lift"),
          _utils.buildTextField(
            controller:serviceChargesController.doneLiftController,
            hintText: "Done Lift",
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Remaining Lift"),
          _utils.buildTextField(
            controller: serviceChargesController.remainingLiftController,
            hintText: "Remaining Lift",
            readOnly: true
          ),
          Center(
            child: Text(
              "Item Details...",
              style: TextStyle(
                fontSize: Get.width / 18,
                fontWeight: FontWeight.bold,
                backgroundColor: Colors.grey[300],
              ),
            ),
          ),
          Center(
            child: Container(
              width: Get.width / 2.5,
              height: Get.width * 0.02,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Block Name"),
          _utils.buildTextField(
            controller: serviceChargesController.blockController,
            hintText: "Block Name",
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Description"),
          _utils.buildTextField(
            controller: serviceChargesController.descriptionController,
            hintText: "Description",
          ),
          SizedBox(height: Get.width / 20),
          _utils.buildLabel("Amount"),
          _utils.buildTextField(
            controller: serviceChargesController.amountController,
            hintText: "Amount",
          ),
          SizedBox(height: Get.width / 20),
          Obx(
            () => Center(
              child: InkWell(
                onTap: serviceChargesController.addOrUpdateItem,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: Get.width / 1.8,
                  padding: EdgeInsets.symmetric(vertical: Get.width * 0.035),
                  decoration: BoxDecoration(
                    color: AppColors.appColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      serviceChargesController.isEditMode.value
                          ? "Update Item"
                          : "Add Item",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Get.width / 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Obx(
            () => serviceChargesController.itemChargeList.isEmpty
                ? const Center(child: Text("No items added"))
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 12,
                      headingRowHeight: 40,
                      dataRowHeight: 48,
                      columns: const [
                        DataColumn(label: Text("Sr No")),
                        DataColumn(label: Text("Block Name")),
                        DataColumn(label: Text("Description")),
                        DataColumn(label: Text("Amount")),
                        DataColumn(label: Text("Action")),
                      ],
                      rows: serviceChargesController.itemChargeList
                          .asMap()
                          .entries
                          .map(
                            (e) => DataRow(
                              cells: [
                                DataCell(Text(e.value.srNo.toString())),
                                DataCell(
                                  SizedBox(
                                    width: 120,
                                    child: Text(
                                      e.value.blockName,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  SizedBox(
                                    width: 150,
                                    child: Text(
                                      e.value.description,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(e.value.amount.toStringAsFixed(2)),
                                ),
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        icon: const Icon(
                                          Icons.edit,
                                          color: Colors.green,
                                          size: 20,
                                        ),
                                        onPressed: () =>
                                            serviceChargesController.editItem(
                                              e.key,
                                            ),
                                      ),
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                          size: 20,
                                        ),
                                        onPressed: () =>
                                            serviceChargesController.deleteItem(
                                              e.key,
                                            ),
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
            controller: serviceChargesController.remarksController,
            hintText: "Remarks",
          ),
          SizedBox(height: Get.width / 15),
          Center(
            child: Container(
              height: Get.width / 4,
              width: Get.width / 5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Get.width / 50),
                border: Border.all(color: AppColors.grey),
              ),
              child: Obx(
                () =>
                    (serviceChargesController.selectedFile != null ||
                        serviceChargesController.image.isNotEmpty)
                    ? badges.Badge(
                        badgeStyle: badges.BadgeStyle(
                          badgeColor: Colors.white,
                          padding: EdgeInsets.all(Get.width / 100),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        badgeContent: GestureDetector(
                          onTap: () {
                            Get.defaultDialog(
                              title: "Delete Service Image",
                              middleText: "Are you sure?",
                              textConfirm: "Yes",
                              textCancel: "No",
                              confirmTextColor: Colors.white,
                              onConfirm: () {
                                serviceChargesController.selectedFile = null;
                                serviceChargesController.image.value = "";
                                print(
                                  "Image1 + ${serviceChargesController.image.value}",
                                );
                                Get.back();
                              },
                            );
                          },
                          child: Icon(Icons.cancel, color: Colors.red),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(Get.width / 50),
                          child: serviceChargesController.selectedFile != null
                              ? Image.file(
                                  serviceChargesController.selectedFile!,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  serviceChargesController.image.value,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (ctx, child, progress) =>
                                      progress == null
                                      ? child
                                      : CircularProgressIndicator(),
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
                          child: Icon(
                            Icons.camera_alt,
                            color: AppColors.appColor,
                          ),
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
                _buildSummaryRow("Total", serviceChargesController.totalAmount),

                _buildEditableSummary(
                  "Received Amount",
                  serviceChargesController.receivedAmountController,
                ),

                Divider(thickness: 1.5),

                _buildSummaryRow(
                  "Remaining Amount",
                  serviceChargesController.remainingAmount,
                  isBold: true,
                ),
              ],
            ),
          ),

          SizedBox(height: Get.width / 25),

          ElevatedButton(
            onPressed: () async {
              String? rawBase64 = await openSignaturePad(context);
              if (rawBase64 != null && rawBase64.isNotEmpty) {
                // Add the proper data URL prefix if not already there
                String fullBase64 = rawBase64.startsWith('data:')
                    ? rawBase64
                    : "data:image/png;base64,$rawBase64";

                // Store for preview
                serviceChargesController.signatureBase64!.value = fullBase64;

                // === CRITICAL: Convert base64 to File for upload ===
                Uint8List bytes = base64Decode(fullBase64.split(',').last);

                // Save to temporary directory
                final tempDir = await getTemporaryDirectory();
                final tempFile = File(
                  '${tempDir.path}/signature_${DateTime.now().millisecondsSinceEpoch}.png',
                );
                await tempFile.writeAsBytes(bytes);

                // Assign to selectedFile1 so it gets uploaded
                serviceChargesController.selectedFile1 = tempFile;

                setState(() {}); // Update UI to show preview
                print(
                  "Signature captured and converted to File: ${serviceChargesController.selectedFile1?.path}",
                );
              }
            },
            child: Text("Add Signature"),
          ),

          /// VIEW MODE → URL IMAGE
          if (serviceChargesController.image1.value != null &&
              serviceChargesController.image1.value.isNotEmpty)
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
                    serviceChargesController.image1.value!,
                    height: Get.width / 2,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Text("Signature not found"),
                  ),
                ],
              ),
            ),

          /// ADD MODE → BASE64 IMAGE
          if (serviceChargesController.signatureBase64 != null &&
              serviceChargesController.signatureBase64!.isNotEmpty)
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
                  bool hasNewSig = serviceChargesController
                      .signatureBase64!
                      .value
                      .isNotEmpty;
                  bool hasOldSig = serviceChargesController.image1.isNotEmpty;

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
                                    base64Decode(
                                      serviceChargesController
                                          .signatureBase64!
                                          .value
                                          .split(',')
                                          .last,
                                    ),
                                    height: Get.width * 0.6,
                                    fit: BoxFit.contain,
                                  )
                                : Image.network(
                                    serviceChargesController.image1.value,
                                    height: Get.width * 0.6,
                                    fit: BoxFit.contain,
                                    loadingBuilder: (c, child, p) => p == null
                                        ? child
                                        : CircularProgressIndicator(),
                                    errorBuilder: (c, e, s) =>
                                        Text("Failed to load signature"),
                                  ),
                          ),
                          SizedBox(height: 10),
                          if (hasNewSig)
                            Center(
                              child: TextButton(
                                onPressed: () =>
                                    serviceChargesController
                                            .signatureBase64!
                                            .value =
                                        "",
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
                          serviceChargesController.signatureBase64!.value =
                              "data:image/png;base64,$base64";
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
    if (serviceChargesController.remarksController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please add remarks",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // List<Map<String, dynamic>> childItems = serviceChargesController.itemChargeList
    //     .map(
    //       (item) => {
    //     "ItemID": item.itemId,
    //     "BrandID": item.brandId,
    //     "Qty": item.qty,
    //     "Rate": item.rate,
    //     "Discount": item.discount,
    //     "Amount": item.amount,
    //     "CGST": item.cgst,
    //     "SGST": item.sgst,
    //     "IGST": item.igst,
    //     "NetAmount": item.netAmount,
    //   },
    // )
    //     .toList();
    List<Map<String, dynamic>> childItems = serviceChargesController
        .itemChargeList
        .map((e) => e.toJson())
        .toList();
    // String solveDateTime = "${controller.solveDateController.text} ${controller.solveTimeController?.text ?? ''}";
    String userIdToPass = GetStorage().read("UserType") == 1
        ? serviceChargesController.selectedUserID.toString()
        : GetStorage().read("UserID").toString();

    /// ✅ CREATE MODEL & PASS IMAGE + SIGN
    ServiceSolveAddModel solveAddModel = ServiceSolveAddModel(
      widget.ComplainId ?? "0",
      userIdToPass, //controller.selectedUserID.toString(),
      serviceChargesController.solveDateController.text,
      serviceChargesController.remarksController.text,
      serviceChargesController.totalAmount.value.toStringAsFixed(2),
      serviceChargesController.doneLiftController.text,
      serviceChargesController.remainingLiftController.text,
      // serviceChargesController.serviceCharge.value.toStringAsFixed(2),
      // serviceChargesController.discount.value.toStringAsFixed(2),
      // "0", // roundOf flag if needed
      // serviceChargesController.roundOff.value.toStringAsFixed(2),
      // serviceChargesController.grandTotal.value.toStringAsFixed(2),
      //serviceChargesController.receivedAmount.value.toStringAsFixed(2),
      (double.tryParse(serviceChargesController.receivedAmountController.text) ?? 0.0).toStringAsFixed(2),
      serviceChargesController.remainingAmount.value.toStringAsFixed(2),
      childItems,

      /// 🔥 IMPORTANT PART
      serviceChargesController.selectedFile, // IMAGE
      serviceChargesController.selectedFile1, // SIGN
    );

  // serviceChargesController.addSolveCall(solveAddModel, widget.from ?? "Add");

    /// 🔥 STORE MODEL TEMP
    serviceChargesController.pendingSolveModel = solveAddModel;

    /// 🔥 SEND OTP FIRST
    serviceChargesController.generatedOtp = serviceChargesController.generateOtp();
    serviceChargesController.otpTime = DateTime.now();
    print("generatedOtp OTP: ${serviceChargesController.generatedOtp}");

    // SmsService.sendServiceCompletionOtpSms(
    //   mobile: serviceChargesController.currentContactNo.value,
    //   otp: serviceChargesController.generatedOtp,
    // );
    print("serviceChargesController.currentContactNo ${serviceChargesController.currentContactNo.value}");

    serviceChargesController.showOtpDialog();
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

  // _utils.buildLabel("Item Name"),
  // SizedBox(height: 8),
  // Obx(
  //       () => controller.isLoading3.value && controller.itemModel.isEmpty
  //       ? Center(child: CircularProgressIndicator())
  //       : DropdownSearch<String>(
  //     items: controller.itemModel
  //         .map((e) => e.data?.first.itemName ?? "")
  //         .toList(),
  //     popupProps: PopupProps.menu(
  //       constraints: BoxConstraints(maxHeight: Get.width / 2),
  //       showSearchBox: true,
  //       searchFieldProps: TextFieldProps(
  //         decoration: InputDecoration(
  //           hintText: "Search Item...",
  //           border: OutlineInputBorder(),
  //         ),
  //       ),
  //     ),
  //     dropdownDecoratorProps: const DropDownDecoratorProps(
  //       dropdownSearchDecoration: InputDecoration(
  //         hintText: "Select Item",
  //         border: OutlineInputBorder(),
  //         contentPadding: EdgeInsets.symmetric(horizontal: 12),
  //       ),
  //     ),
  //     onChanged: (String? value) {
  //       if (value != null) {
  //         var selectedItem = controller.itemModel.firstWhere(
  //               (e) => e.data!.first.itemName == value,
  //         );
  //         serviceChargesController.selectedItem.value = value;
  //         serviceChargesController.selectedItemID.value = selectedItem
  //             .data!
  //             .first
  //             .itemID
  //             .toString(); // ← CHANGE HERE IF FIELD NAME IS DIFFERENT
  //
  //         // Reset brand and rate
  //         serviceChargesController.selectedBrand.value = "";
  //         serviceChargesController.selectedBrandID.value = "";
  //         serviceChargesController.rateController.clear();
  //         serviceChargesController.calculateAmount();
  //
  //         // Load brands
  //         controller.getBrandCall(
  //           serviceChargesController.selectedItemID.value,
  //         );
  //       }
  //     },
  //     selectedItem: serviceChargesController.selectedItem.value.isEmpty
  //         ? null
  //         : serviceChargesController.selectedItem.value,
  //   ),
  // ),
  // // Brand Name Dropdown
  // SizedBox(height: Get.width / 20),
  // _utils.buildLabel("Brand Name"),
  // SizedBox(height: Get.width / 20),
  // Obx(() {
  //   if (serviceChargesController.selectedItemID.value.isEmpty) {
  //     return Text(
  //       "Please select an item first",
  //       style: TextStyle(color: Colors.grey),
  //     );
  //   }
  //   if (controller.isLoading3.value) {
  //     return Center(child: CircularProgressIndicator());
  //   }
  //   if (controller.brandModel.isEmpty) {
  //     return Text(
  //       "No brands found",
  //       style: TextStyle(color: Colors.orange),
  //     );
  //   }
  //
  //   return DropdownSearch<String>(
  //     items: controller.brandModel
  //         .map((e) => e.data?.first.brandName ?? "")
  //         .toList(),
  //     popupProps: PopupProps.menu(
  //       showSearchBox: true,
  //       constraints: BoxConstraints(maxHeight: Get.width / 2),
  //       searchFieldProps: TextFieldProps(
  //         decoration: InputDecoration(
  //           hintText: "Search Brand...",
  //           border: OutlineInputBorder(),
  //         ),
  //       ),
  //     ),
  //     dropdownDecoratorProps: DropDownDecoratorProps(
  //       dropdownSearchDecoration: InputDecoration(
  //         hintText: "Select Brand",
  //         border: OutlineInputBorder(),
  //         contentPadding: EdgeInsets.symmetric(horizontal: 12),
  //       ),
  //     ),
  //     onChanged: (String? value) {
  //       if (value != null) {
  //         var selectedBrand = controller.brandModel.firstWhere(
  //               (e) => e.data!.first.brandName == value,
  //         );
  //
  //         serviceChargesController.selectedBrand.value = value;
  //         serviceChargesController.selectedBrandID.value = selectedBrand
  //             .data!
  //             .first
  //             .brandId
  //             .toString(); // ← Adjust if field is brandId
  //
  //         // AUTO FILL RATE
  //         double rate =
  //             selectedBrand.data!.first.rate ??
  //                 0.0; // ← Common names: Rate, rate, Price, MRP
  //         serviceChargesController.rateController.text = rate.toStringAsFixed(2);
  //
  //         serviceChargesController.calculateAmount(); // Update amount live
  //       }
  //     },
  //     selectedItem: serviceChargesController.selectedBrand.value.isEmpty
  //         ? null
  //         : serviceChargesController.selectedBrand.value,
  //   );
  // }),
  // // Quantity
  // SizedBox(height: Get.width / 20),
  // _utils.buildLabel("Quantity"),
  // SizedBox(height: 8),
  // _utils.buildTextField(
  //   controller: serviceChargesController.quantityController,
  //   hintText: "Quantity",
  //   keyboardType: TextInputType.number,
  //   onChanged: (_) => serviceChargesController.calculateAmount(),
  // ),
  // // Rate
  // SizedBox(height: Get.width / 20),
  // _utils.buildLabel("Rate"),
  // SizedBox(height: 8),
  // _utils.buildTextField(
  //   controller: serviceChargesController.rateController,
  //   hintText: "Rate",
  //   keyboardType: TextInputType.number,
  //   onChanged: (_) => serviceChargesController.calculateAmount(),
  // ),
  // // Discount (+/-)
  // SizedBox(height: Get.width / 20),
  // Row(
  //   children: [
  //     _utils.buildLabel("Discount"),
  //     SizedBox(width: Get.width / 22),
  //     Obx(
  //           () => Container(
  //         width: Get.width / 4,
  //         padding: EdgeInsets.symmetric(horizontal: 8),
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade400),
  //           borderRadius: BorderRadius.circular(8),
  //           color: Colors.white,
  //         ),
  //         child: DropdownButton<String>(
  //           value: serviceChargesController.discountSign.value.isEmpty
  //               ? null
  //               : serviceChargesController.discountSign.value,
  //           hint: Text("Select"),
  //           isExpanded: true,
  //           underline: SizedBox(),
  //           items: [
  //             DropdownMenuItem(
  //               value: "+",
  //               child: Text(
  //                 "+",
  //                 style: TextStyle(fontWeight: FontWeight.bold),
  //               ),
  //             ),
  //             DropdownMenuItem(
  //               value: "-",
  //               child: Text(
  //                 "-",
  //                 style: TextStyle(fontWeight: FontWeight.bold),
  //               ),
  //             ),
  //           ],
  //           onChanged: (val) {
  //             if (val != null) {
  //               serviceChargesController.discountSign.value = val;
  //               serviceChargesController.calculateAmount();
  //             }
  //           },
  //         ),
  //       ),
  //     ),
  //     SizedBox(width: Get.width / 22),
  //     Expanded(
  //       child: Obx(
  //             () => serviceChargesController.discountSign.value.isEmpty
  //             ? SizedBox()
  //             : _utils.buildTextField(
  //           controller: serviceChargesController.discController,
  //           hintText: "0.00",
  //           keyboardType: TextInputType.numberWithOptions(
  //             decimal: true,
  //           ),
  //           onChanged: (_) => serviceChargesController.calculateAmount(),
  //         ),
  //       ),
  //     ),
  //   ],
  // ),
  // // Amount (Auto)
  // SizedBox(height: Get.width / 20),
  // _utils.buildLabel("Amount"),
  // SizedBox(height: Get.width / 20),
  // _utils.buildTextField(
  //   readOnly: true,
  //   controller: serviceChargesController.amountController,
  //   hintText: "Amount",
  // ),
  // SizedBox(height: Get.width / 15),
  // Obx(
  //       () => SizedBox(
  //     width: double.infinity,
  //     child: ElevatedButton(
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: AppColors.appColor,
  //         padding: EdgeInsets.symmetric(vertical: 14),
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(12),
  //         ),
  //       ),
  //       onPressed: serviceChargesController.addOrUpdateItem,
  //       child: Text(
  //         serviceChargesController.isEditMode.value ? "Update Item" : "Add Item",
  //         style: TextStyle(
  //           fontSize: 16,
  //           fontWeight: FontWeight.bold,
  //           color: Colors.white,
  //         ),
  //       ),
  //     ),
  //   ),
  // ),
  // SizedBox(height: Get.width / 15),
  // Text(
  //   "Added Items",
  //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  // ),
  // SizedBox(height: Get.width / 15),
  // Obx(
  //       () => serviceChargesController.itemList.isEmpty
  //       ? const Center(
  //     child: Text(
  //       "No items added yet",
  //       style: TextStyle(color: Colors.grey),
  //     ),
  //   )
  //       : SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: DataTable(
  //       columns: const [
  //         DataColumn(
  //           label: Text(
  //             "Sr",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Item",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Brand",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Qty",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Rate",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Disc",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "CGST",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "SGST",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Net",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //         DataColumn(
  //           label: Text(
  //             "Action",
  //             style: TextStyle(fontWeight: FontWeight.bold),
  //           ),
  //         ),
  //       ],
  //       rows: serviceChargesController.itemList
  //           .map(
  //             (e) => DataRow(
  //           cells: [
  //             DataCell(Text(e.srNo)),
  //             DataCell(Text(e.itemName)),
  //             DataCell(Text(e.brandName)),
  //             DataCell(Text(e.qty.toString())),
  //             DataCell(Text(e.rate.toStringAsFixed(2))),
  //             DataCell(Text(e.discount.toStringAsFixed(2))),
  //             DataCell(Text(e.cgst.toStringAsFixed(2))),
  //             DataCell(Text(e.sgst.toStringAsFixed(2))),
  //             DataCell(Text(e.netAmount.toStringAsFixed(2))),
  //             DataCell(
  //               Row(
  //                 children: [
  //                   IconButton(
  //                     icon: Icon(
  //                       Icons.edit,
  //                       color: Colors.green,
  //                     ),
  //                     onPressed: () => serviceChargesController.editItem(e),
  //                   ),
  //                   IconButton(
  //                     icon: Icon(
  //                       Icons.delete,
  //                       color: Colors.red,
  //                     ),
  //                     onPressed: () =>
  //                         serviceChargesController.deleteItem(e.srNo),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         ),
  //       )
  //           .toList(),
  //     ),
  //   ),
  // ),
  // SizedBox(height: Get.width / 20),
  // _utils.buildLabel("Remarks"),
  // SizedBox(height: Get.width / 15),
  // _utils.buildTextField(
  //   controller: serviceChargesController.remarksController,
  //   hintText: "Remarks",
  // ),
  // SizedBox(height: Get.width / 15),
  //
  // Center(
  //   child: Container(
  //     height: Get.width / 4,
  //     width: Get.width / 5,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(Get.width / 50),
  //       border: Border.all(color: AppColors.grey),
  //     ),
  //     child: Obx(() =>
  //     (serviceChargesController.selectedFile != null || serviceChargesController.image.isNotEmpty)
  //         ? badges.Badge(
  //       badgeStyle: badges.BadgeStyle(
  //         badgeColor: Colors.white,
  //         padding: EdgeInsets.all(Get.width / 100),
  //         borderRadius: BorderRadius.circular(4),
  //       ),
  //       badgeContent: GestureDetector(
  //         onTap: () {
  //           Get.defaultDialog(
  //             title: "Delete Service Image",
  //             middleText: "Are you sure?",
  //             textConfirm: "Yes",
  //             textCancel: "No",
  //             confirmTextColor: Colors.white,
  //             onConfirm: () {
  //               serviceChargesController.selectedFile = null;
  //               serviceChargesController.image.value = "";
  //               print("Image1 + ${serviceChargesController.image.value}");
  //               Get.back();
  //             },
  //           );
  //         },
  //         child: Icon(Icons.cancel, color: Colors.red),
  //       ),
  //       child: ClipRRect(
  //         borderRadius: BorderRadius.circular(Get.width / 50),
  //         child: serviceChargesController.selectedFile != null
  //             ? Image.file(serviceChargesController.selectedFile!, fit: BoxFit.cover)
  //             : Image.network(
  //           serviceChargesController.image.value,
  //           fit: BoxFit.cover,
  //           loadingBuilder: (ctx, child, progress) =>
  //           progress == null ? child : CircularProgressIndicator(),
  //           errorBuilder: (ctx, err, st) => Image.asset(
  //             'assets/images/placeholder.jpeg',
  //             fit: BoxFit.cover,
  //           ),
  //         ),
  //       ),
  //     )
  //         : badges.Badge(
  //       badgeStyle: badges.BadgeStyle(
  //         badgeColor: Colors.white,
  //         padding: EdgeInsets.all(Get.width / 100),
  //         borderRadius: BorderRadius.circular(4),
  //       ),
  //       badgeContent: GestureDetector(
  //         onTap: showBottomSheet,
  //         child: Icon(Icons.camera_alt, color: AppColors.appColor),
  //       ),
  //       child: ClipRRect(
  //         borderRadius: BorderRadius.circular(Get.width / 50),
  //         child: Image.asset(
  //           'assets/images/placeholder.jpeg',
  //           fit: BoxFit.cover,
  //         ),
  //       ),
  //     ),
  //     ),
  //   ),
  // ),
  // SizedBox(height: Get.width / 15),
  // Container(
  //   padding: EdgeInsets.all(Get.width / 20),
  //   decoration: BoxDecoration(
  //     color: AppColors.appColor.withOpacity(0.1),
  //     borderRadius: BorderRadius.circular(12),
  //   ),
  //   child: Column(
  //     children: [
  //       _buildSummaryRow("Total", serviceChargesController.totalAmount),
  //       _buildSummaryRow("CGST Amt", serviceChargesController.cgstAmt),
  //       _buildSummaryRow("SGST Amt", serviceChargesController.sgstAmt),
  //       _buildEditableSummary("Service Charge", serviceChargesController.serviceChargeController,),
  //       _buildEditableSummary("Discount", serviceChargesController.discountController,),
  //       _buildEditableSummary("Round Off", serviceChargesController.roundOffController,),
  //       Divider(thickness: 1.5),
  //       _buildSummaryRow("Grand Total", serviceChargesController.grandTotal, isBold: true,),
  //       SizedBox(height: Get.width / 44),
  //       _buildEditableSummary("Received Amount", serviceChargesController.receivedAmountController,),
  //       _buildSummaryRow("Remaining Amount", serviceChargesController.remainingAmount, isBold: true,),
  //     ],
  //   ),
  // ),
  // SizedBox(height: Get.width / 25),
  //
  // ElevatedButton(
  //   onPressed: () async {
  //     String? rawBase64 = await openSignaturePad(context);
  //     if (rawBase64 != null && rawBase64.isNotEmpty) {
  //       // Add the proper data URL prefix if not already there
  //       String fullBase64 = rawBase64.startsWith('data:')
  //           ? rawBase64
  //           : "data:image/png;base64,$rawBase64";
  //
  //       // Store for preview
  //       serviceChargesController.signatureBase64!.value = fullBase64;
  //
  //       // === CRITICAL: Convert base64 to File for upload ===
  //       Uint8List bytes = base64Decode(fullBase64.split(',').last);
  //
  //       // Save to temporary directory
  //       final tempDir = await getTemporaryDirectory();
  //       final tempFile = File('${tempDir.path}/signature_${DateTime.now().millisecondsSinceEpoch}.png');
  //       await tempFile.writeAsBytes(bytes);
  //
  //       // Assign to selectedFile1 so it gets uploaded
  //       serviceChargesController.selectedFile1 = tempFile;
  //
  //       setState(() {});  // Update UI to show preview
  //       print("Signature captured and converted to File: ${serviceChargesController.selectedFile1?.path}");
  //     }
  //   },
  //   child: Text("Add Signature"),
  // ),
  //
  // /// VIEW MODE → URL IMAGE
  // if (serviceChargesController.image1.value != null && serviceChargesController.image1.value.isNotEmpty)
  //   Container(
  //     padding: const EdgeInsets.all(8),
  //     decoration: BoxDecoration(
  //       border: Border.all(color: Colors.grey),
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         const Text(
  //           "Signature Preview",
  //           style: TextStyle(fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(height: Get.width / 25),
  //         Image.network(
  //           serviceChargesController.image1.value!,
  //           height: Get.width / 2,
  //           fit: BoxFit.contain,
  //           errorBuilder: (_, __, ___) => const Text("Signature not found"),
  //         ),
  //       ],
  //     ),
  //   ),
  //
  // /// ADD MODE → BASE64 IMAGE
  // if (serviceChargesController.signatureBase64 != null &&
  //     serviceChargesController.signatureBase64!.isNotEmpty)
  //
  //   Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         "Customer Signature",
  //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //       ),
  //       SizedBox(height: 12),
  //
  //       // Show existing signature OR allow new one
  //       Obx(() {
  //         bool hasNewSig = serviceChargesController.signatureBase64!.value.isNotEmpty;
  //         bool hasOldSig = serviceChargesController.image1.isNotEmpty;
  //
  //         if (hasNewSig || hasOldSig) {
  //           return Container(
  //             padding: EdgeInsets.all(12),
  //             decoration: BoxDecoration(
  //               border: Border.all(color: Colors.grey),
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: Column(
  //               children: [
  //                 Center(
  //                   child: hasNewSig
  //                       ? Image.memory(
  //                     base64Decode(serviceChargesController.signatureBase64!.value.split(',').last),
  //                     height: Get.width * 0.6,
  //                     fit: BoxFit.contain,
  //                   )
  //                       : Image.network(
  //                     serviceChargesController.image1.value,
  //                     height: Get.width * 0.6,
  //                     fit: BoxFit.contain,
  //                     loadingBuilder: (c, child, p) => p == null ? child : CircularProgressIndicator(),
  //                     errorBuilder: (c, e, s) => Text("Failed to load signature"),
  //                   ),
  //                 ),
  //                 SizedBox(height: 10),
  //                 if (hasNewSig)
  //                   Center(
  //                     child: TextButton(
  //                       onPressed: () => serviceChargesController.signatureBase64!.value = "",
  //                       child: Text("Clear New Signature"),
  //                     ),
  //                   ),
  //               ],
  //             ),
  //           );
  //         }
  //
  //         // No signature yet → show button
  //         return Center(
  //           child: ElevatedButton(
  //             onPressed: () async {
  //               String? base64 = await openSignaturePad(context);
  //               if (base64 != null && base64.isNotEmpty) {
  //                 serviceChargesController.signatureBase64!.value = "data:image/png;base64,$base64";
  //               }
  //             },
  //             child: Text("Add Customer Signature"),
  //           ),
  //         );
  //       }),
  //     ],
  //   ),
}
