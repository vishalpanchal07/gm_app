import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gmapp/ui/service/service_list.dart';
import 'package:open_filex/open_filex.dart';
import 'package:pdf/pdf.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../api/api_call.dart';
import '../../common/app_colors.dart';
import '../../common/constant.dart';
import '../../common/display_loader.dart';
class ServicePdf extends StatefulWidget {
  String? id;
  String? servicePrint;
  ServicePdf({super.key, this.id, this.servicePrint});

  @override
  State<ServicePdf> createState() => _ServicePdfState();
}

class _ServicePdfState extends State<ServicePdf> {
  late Future<Uint8List?> _pdfBytes; // Initialize as late
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    super.initState();
    _pdfBytes = APICall().fetchServiceReturnPdf(widget.id.toString()); // Initialize directly
    print("_pdfBytes: ${_pdfBytes}");
  }

  Future<bool> _checkStoragePermission() async {
    final androidVersion = Platform.isAndroid ? await _getAndroidSDKVersion() : 0;
    if (androidVersion >= 30) {
      return await Permission.manageExternalStorage.request().isGranted;
    } else {
      return await Permission.storage.request().isGranted;
    }
  }

  Future<int> _getAndroidSDKVersion() async {
    final plugin = DeviceInfoPlugin();
    final androidInfo = await plugin.androidInfo;
    return androidInfo.version.sdkInt ?? 0;
  }

  Future<Directory?> _getSaveDirectory() async {
    final platform = Platform.isAndroid ? 'Download/BS_Service_pdf' : '';
    final directory = Directory('/storage/emulated/0/$platform');
    if (!directory.existsSync()) {
      return await directory.create(recursive: true);
    }
    return directory;
  }


  void savePDF() async {
    try {
      final directory = await _getSaveDirectory();

      final fileName =
          'Service_${widget.servicePrint ?? 'Service_${widget.id}'}.pdf';
      final filePath = '${directory!.path}/$fileName';

      final pdfUrl =
          "${Constant.API_PDF_URL}/ServiceRegistrationMasters/GenerateReport/${widget.id}";
          // "?LetterHeadYN=0"
          // "&PrintAddOnsYN=0"
          // "&PrintAddlFeaturesYN=0"
          // "&PrintStdAccessoriesYN=0"
          // "&PrintTaxDetailsYN=0";

      final dio = Dio();
      final response = await dio.get(
        pdfUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode == 200) {
        final file = File(filePath);
        await file.writeAsBytes(response.data);

        showCustomSnackbar(
          context,
          "PDF saved successfully",
          filePath,
        );
      } else {
        throw Exception("Failed to download PDF");
      }
    } catch (e) {
      print("Download error: $e");
      showCustomSnackbar(context, "Error downloading PDF", "");
    }
  }

  void printPdf() async {
    try {
      final pdfBytes = await APICall().fetchServiceReturnPdf(widget.id.toString());
      await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdfBytes);
      showCustomSnackbar(context, "Printing PDF...", "");
    } catch (e) {
      print("Error printing PDF: $e");
      showCustomSnackbar(context, "Error printing PDF: $e", "");
    }
  }

  void _openFile(String filePath) async {
    try {
      final result = await OpenFilex.open(filePath);
      if (result.type != ResultType.done) {
        print('Error opening file: ${result.message}');
        showCustomSnackbar(context, "Error opening file: ${result.message}", "");
      }
    } catch (e) {
      print("Error opening file: $e");
      showCustomSnackbar(context, "Error opening file: $e", "");
    }
  }

  void showCustomSnackbar(BuildContext context, String message, String path) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      backgroundColor: message.contains("Error") ? Colors.red : Colors.green,
      duration: Duration(seconds: 4),
      action: path.isNotEmpty
          ? SnackBarAction(
        label: "Open",
        textColor: Colors.white,
        onPressed: () {
          _openFile(path);
        },
      )
          : null,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        Get.offAll(
          ServiceListScreen(),
          transition: Transition.rightToLeft,
          duration: Duration(milliseconds: 500),
        );
      },
      child: Scaffold(
        key: scaffoldMessengerKey,
        appBar: AppBar(
          backgroundColor: AppColors.dash_1,
          centerTitle: true,
          title: Text(
            'Service Pdf',
            style: TextStyle(
              color: AppColors.white,
              fontFamily: "plus",
              fontSize: Get.width / 18,
            ),
          ),
          iconTheme: IconThemeData(color: Colors.white),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {
              Get.offAll(
                ServiceListScreen(),
                transition: Transition.rightToLeft,
                duration: Duration(milliseconds: 500),
              );
            },
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.download),
              onPressed: savePDF,
            ),
            IconButton(
              icon: Icon(Icons.print),
              onPressed: printPdf,
            ),
          ],
        ),
        body: FutureBuilder<Uint8List?>(
          future: _pdfBytes,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: displayLoader());
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Error loading PDF: ${snapshot.error}",
                  style: TextStyle(color: Colors.red),
                ),
              );
            } else if (snapshot.hasData && snapshot.data != null) {
              return SfPdfViewer.memory(
                snapshot.data!,
                key: _pdfViewerKey,
              );
            } else {
              return Center(child: Text("No Service PDF data available"));
            }
          },
        ),
      ),
    );
  }
}
