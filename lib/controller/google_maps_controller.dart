import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../api/api_call.dart';
import '../model/GetServiceUserLocation_Model.dart';
import '../model/google_maps_model.dart';

class GoogleMapsController extends GetxController {
  Rx<GoogleMapsModel?> googleMapsModel = Rx<GoogleMapsModel?>(null); // Use Rx<GoogleMapsModel?>
  Rx<GetServiceUserLocationModel?> googleServiceUserLocationMapsModel = Rx<GetServiceUserLocationModel?>(null); // Use Rx<GoogleMapsModel?>
  var isLoading = false.obs;
  var isLoading1 = false.obs;


  void currentLocationCall(String EmployeeID) {
    isLoading(true);
    APICall().googleLocationResponse(EmployeeID).then((value) {
      googleMapsModel(value);
      isLoading(false);
      update();
    }).catchError((error) {
      isLoading(false);
      print("API Error: $error");
    });
  }
  void currentServiceUserLocationCall(String EmployeeID) {
    isLoading1(true);
    APICall().googleServiceUserLocationResponse(EmployeeID).then((value) {
      googleServiceUserLocationMapsModel(value);
      isLoading1(false);
      update();
    }).catchError((error) {
      isLoading1(false);
      print("API Error: $error");
    });
  }
}
