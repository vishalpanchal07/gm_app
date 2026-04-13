
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_call.dart';
import '../common/app_colors.dart';
import '../model/add_follow_up_model.dart';
import '../model/edit_follow_up_model.dart';
import 'dasboard_controller.dart';


class AddFollowUpController extends GetxController {
  RxList<AddFollowUpModel> addfollowList = <AddFollowUpModel>[].obs;
  late Future<AddFollowUpModel> addfollowObs;
  RxList<EditVisitFollowUpListModel> editFollowList =
      <EditVisitFollowUpListModel>[].obs;
  late Future<EditVisitFollowUpListModel> editFollowListObs;
  var isLoading = false.obs;

  DashBoardController _dashBoardController = Get.put(DashBoardController());


  TextEditingController departMentController = TextEditingController();
  TextEditingController personNameController = TextEditingController();
  TextEditingController followUpController = TextEditingController();
  TextEditingController nextFollowupController = TextEditingController();


  void addFollowCall(
      String VisitEntryID,
      String Department,
      String PersonName,
      String FollowupDetails,
      String NextFollowupVisitDate,
      String Status,
      ) {
    isLoading(true);
    addfollowObs = APICall().addFollowUpResponse(VisitEntryID, Department,
        PersonName, FollowupDetails, NextFollowupVisitDate, Status);
    addfollowObs.then((value) {
      addfollowList.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.green);

        // Get.offAll(SiteVisitScreen());
      } else if (value.status == 201) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }

  void editFollowUpListCall(
      String VisitEntryID,
      String Department,
      String PersonName,
      String FollowupDetails,
      String NextFollowupVisitDate,
      String Status,
      String VisitFollowupID,
      ) {
    isLoading(true);
    editFollowListObs = APICall().editVisitFollowUpResponse(
      VisitEntryID,
      Department,
      PersonName,
      FollowupDetails,
      NextFollowupVisitDate,
      Status,
      VisitFollowupID,
    );
    editFollowListObs.then((value) {
      editFollowList.add(value);
      isLoading(false);
      update();
      if (value.status == 200) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.green);

        // Get.offAll(SiteVisitScreen());
      } else if (value.status == 201) {
        Get.snackbar('Alert', value.message.toString(),
            colorText: AppColors.white, backgroundColor: Colors.red);
      }
    });
  }
}