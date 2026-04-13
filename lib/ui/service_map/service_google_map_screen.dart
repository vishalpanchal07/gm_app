import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get_storage/get_storage.dart';
import 'package:gmapp/ui/service_map/service_employee_list_screen.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'dart:ui' as ui;
import 'package:get/get.dart';

import '../../controller/google_maps_controller.dart';
import '../dashboard/dashbaord_screen.dart';

class ServiceGoogleMapScreen extends StatefulWidget {
  String? EmployeeID;

  ServiceGoogleMapScreen({super.key, this.EmployeeID});

  @override
  State<ServiceGoogleMapScreen> createState() => _ServiceGoogleMapScreenState();
}

class _ServiceGoogleMapScreenState extends State<ServiceGoogleMapScreen> {
  late GoogleMapController _mapController;
  GoogleMapsController _googleMapsController = Get.put(GoogleMapsController());

  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  List<List<Map<String, String>>> routejson = [];

  LatLng _initialPosition = LatLng(23.0225, 72.5714);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _googleMapsController.currentServiceUserLocationCall(widget.EmployeeID ?? "");
      print("selected employee id: ${widget.EmployeeID}");
    });
  }

  Future<BitmapDescriptor> _createCustomMarker(String text) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = Colors.red;
    final double size = 60.0;

    // Draw a circle
    canvas.drawCircle(Offset(size / 2, size / 2), size / 2, paint);

    // Add number text
    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.text = TextSpan(
      text: text,
      style: TextStyle(
          fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
    );

    textPainter.layout();
    textPainter.paint(
        canvas,
        Offset(
            (size - textPainter.width) / 2, (size - textPainter.height) / 2));

    final img = await pictureRecorder
        .endRecording()
        .toImage(size.toInt(), size.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ever(_googleMapsController.googleServiceUserLocationMapsModel, (_) {
      if (_googleMapsController.googleServiceUserLocationMapsModel.value != null) {
        _updateRouteData();
      }
    });
  }

  void _updateRouteData() {
    routejson.clear();

    final apiData = _googleMapsController.googleServiceUserLocationMapsModel.value?.data;

    if (apiData == null || apiData.isEmpty) return;

    bool firstLocationSet = false;
    List<Map<String, String>> sequentialRoute = [];

    for (var data in apiData) {
      if (data.lat != null && data.long != null) {
        if (!firstLocationSet) {
          _initialPosition = LatLng(
            double.parse(data.lat!),
            double.parse(data.long!),
          );
          firstLocationSet = true;
        }

        sequentialRoute.add({
          "Lat": data.lat!,
          "Lng": data.long!,
          "time": "Start: ${data.solveDate ?? ''}"
        });
      }

      if (data.endLat != null && data.endLong != null) {
        sequentialRoute.add({
          "Lat": data.endLat!,
          "Lng": data.endLong!,
          "time": "End: ${data.endTime ?? ''}"
        });
      }
    }

    if (sequentialRoute.isNotEmpty) {
      routejson.add(sequentialRoute);
    }

    _createPolylines();
    _createMarkers();
    setState(() {});
  }

  void _createPolylines() {
    _polylines.clear();

    final list = _googleMapsController.googleServiceUserLocationMapsModel.value?.data;
    if (list == null || list.isEmpty) return;

    for (int i = 0; i < list.length; i++) {
      final current = list[i];

      // ---------- 1️⃣ START → END (Horizontal line) ----------
      if (current.lat != null &&
          current.long != null &&
          current.endLat != null &&
          current.endLong != null) {
        _polylines.add(

          Polyline(
            polylineId: PolylineId("segment_$i"),
            points: [
              LatLng(double.parse(current.lat!), double.parse(current.long!)),
              LatLng(
                  double.parse(current.endLat!), double.parse(current.endLong!)),
            ],
            color: Colors.red,
            width: 5,
          ),
        );
      }

      // ---------- 2️⃣ END(i) → START(i+1) (Vertical connector) ----------
      if (i < list.length - 1) {
        final next = list[i + 1];

        if (current.endLat != null &&
            current.endLong != null &&
            next.lat != null &&
            next.long != null) {
          _polylines.add(
            Polyline(
              polylineId: PolylineId("connector_$i"),
              points: [
                LatLng(double.parse(current.endLat!),
                    double.parse(current.endLong!)),
                LatLng(double.parse(next.lat!), double.parse(next.long!)),
              ],
              color: Colors.red, // connector color
              width: 3,
              patterns: [
                PatternItem.dash(10),
                PatternItem.gap(6),
              ],
            ),
          );
        }
      }
    }

    setState(() {});
  }


  Future<void> _createMarkers() async {
    _markers.clear();

    final list = _googleMapsController.googleServiceUserLocationMapsModel.value?.data;
    if (list == null || list.isEmpty) return;

    for (int i = 0; i < list.length; i++) {
      final item = list[i];
      final markerNumber = (i + 1).toString();

      // ---------- START ----------
      if (item.lat != null && item.long != null) {
        final startLat = double.parse(item.lat!);
        final startLng = double.parse(item.long!);

        _markers.add(
          Marker(
            markerId: MarkerId("start_$i"),
            position: LatLng(startLat, startLng),
            icon: await _createCustomMarker(markerNumber),
            onTap: () {
              _getAddressFromLatLng(
                startLat,
                startLng,
                "Start Time : ${item.solveDate ?? '-'}",
                "End Time   : ${item.endTime ?? '-'}",
              );
            },
          ),
        );
      }

      // ---------- END ----------
      if (item.endLat != null && item.endLong != null) {
        final endLat = double.parse(item.endLat!);
        final endLng = double.parse(item.endLong!);

        _markers.add(
          Marker(
            markerId: MarkerId("end_$i"),
            position: LatLng(endLat, endLng),
            icon: await _createCustomMarker(markerNumber),
            onTap: () {
              _getAddressFromLatLng(
                endLat,
                endLng,
                "Start Time : ${item.solveDate ?? '-'}",
                "End Time   : ${item.endTime ?? '-'}",
              );
            },
          ),
        );
      }
    }

    setState(() {});
  }


  // Future<void> _createMarkers() async {
  //   _markers.clear();
  //
  //   final list = _googleMapsController.googleMapsModel.value?.data;
  //   if (list == null || list.isEmpty) return;
  //
  //   for (int i = 0; i < list.length; i++) {
  //     final item = list[i];
  //     final markerNumber = (i + 1).toString();
  //
  //     // -------- START MARKER --------
  //     if (item.lat != null && item.long != null) {
  //       double lat = double.parse(item.lat!);
  //       double lng = double.parse(item.long!);
  //
  //       _markers.add(
  //         Marker(
  //           markerId: MarkerId("start_$i"),
  //           position: LatLng(lat, lng),
  //           icon: await _createCustomMarker(markerNumber),
  //           onTap: () {
  //             _getAddressFromLatLng(
  //               lat,
  //               lng,
  //               "Start Time : ${item.solveDate}",
  //               "End Time   : ${item.endTime}",
  //             );
  //           },
  //         ),
  //       );
  //     }
  //
  //     // -------- END MARKER --------
  //     if (item.endLat != null && item.endLong != null) {
  //       double lat = double.parse(item.endLat!);
  //       double lng = double.parse(item.endLong!);
  //
  //       _markers.add(
  //         Marker(
  //           markerId: MarkerId("end_$i"),
  //           position: LatLng(lat, lng),
  //           icon: await _createCustomMarker(markerNumber),
  //           onTap: () {
  //             _getAddressFromLatLng(
  //               lat,
  //               lng,
  //               "Start Time : ${item.solveDate}",
  //               "End Time   : ${item.endTime}",
  //             );
  //           },
  //         ),
  //       );
  //     }
  //   }
  //
  //   setState(() {});
  // }

  Future<BitmapDescriptor> _createNumberMarker(String number) async {
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(recorder);

    const double size = 90;
    final Paint paint = Paint()..color = Colors.red;

    canvas.drawCircle(
      Offset(size / 2, size / 2),
      size / 2,
      paint,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: number,
        style: TextStyle(
          color: Colors.white,
          fontSize: 42,
          fontWeight: FontWeight.bold,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size - textPainter.width) / 2,
        (size - textPainter.height) / 2,
      ),
    );

    final img = await recorder.endRecording().toImage(size.toInt(), size.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  Future<void> _getAddressFromLatLng(
      double lat, double lng, String startTime, String endTime) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        String address =
            "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";

        _showPlaceInfoDialog(address, startTime, endTime);
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _showPlaceInfoDialog(String address, String startTime, String endTime) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Place Information"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$address"),
              SizedBox(height: 10),
              Text(startTime),
              Text(endTime),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_googleMapsController.isLoading1.value) {
        return Center(child: CircularProgressIndicator());
      }

      return WillPopScope(
        onWillPop: () async {
          if (GetStorage().read("UserType") == "1") {
            Get.offAll(ServiceEmployeeListScreen());
          } else {
            Get.offAll(DashBoardScreen());
          }

          return false;
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text("Service Route Map"),
            leading: IconButton(
                onPressed: () {
                  Get.to(DashBoardScreen());
                }, icon: Icon(CupertinoIcons.back)),
          ),
          body:  Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: _initialPosition,
                  zoom: 120,
                ),
                polylines: _polylines,
                markers: _markers,
                onMapCreated: (GoogleMapController controller) {
                  _mapController = controller;
                  print("Map created, initial position: $_initialPosition");
                },
              ),
              if (_markers.isEmpty && !_googleMapsController.isLoading1.value)
                Center(
                  child: Card(
                    color: Colors.red,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Location data is not available.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: Get.width/20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // body: GoogleMap(
          //   initialCameraPosition: CameraPosition(
          //     target: _initialPosition,
          //     zoom: 20,
          //   ),
          //   polylines: _polylines,
          //   markers: _markers,
          //   onMapCreated: (GoogleMapController controller) {
          //     _mapController = controller;
          //   },
          // ),
        ),
      );
    });
  }
}
