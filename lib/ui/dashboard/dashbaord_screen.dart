import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import '../../common/app_colors.dart';
import '../../common/app_font_size.dart';
import '../../common/custom_drawer.dart';
import '../../common/display_loader.dart';
import '../../common/utils.dart';
import '../../controller/attedance_controller.dart';
import '../../controller/dasboard_controller.dart';
import '../../controller/timer_controller.dart';
import '../complain/complain_List.dart';
import '../service/service_list.dart';

class DashBoardScreen extends StatefulWidget {
  @override
  _DashBoardScreenState createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with TickerProviderStateMixin {
  DashBoardController _dashBoardController = Get.put(DashBoardController());

  AttendanceController _attendanceController = Get.put(AttendanceController());
  TimerController timerController = Get.find<TimerController>();
  MotionTabBarController? _motionTabBarController;
  late TabController _tabController;

  //VisitController _visitController = Get.put(VisitController());
  Utils utils = Utils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchLocation();
    _tabController = TabController(length: 2, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _dashBoardController.currentMonthDashBoardCall(
          // "True"
      );
    },);
    // _tabController.addListener(() {
    //   if (_tabController.indexIsChanging) {
    //     // Call API based on the selected tab index
    //     if (_tabController.index == 0) {
    //       SchedulerBinding.instance.scheduleFrameCallback((_) {
    //         _dashBoardController.currentMonthDashBoardCall(
    //             "True"
    //         );
    //       });
    //     } else if (_tabController.index == 1) {
    //       SchedulerBinding.instance.scheduleFrameCallback((_) {
    //         _dashBoardController.currentMonthDashBoardCall(
    //             "False"
    //         );
    //       });
    //     }
    //   }
    // });

    checkAndResetLastCheckInDate();
    checkAndResetLastBreakCheckInDate();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 1,
      length: 5,
      vsync: this,
    );

    print("Lat1 + ${GetStorage().read('lat')}");
    print("Long1 + ${GetStorage().read('long')}");

    print("user_id + ${GetStorage().read('UserID')}");

    // SchedulerBinding.instance.scheduleFrameCallback((_) {
    //
    // });
  }

  String getTimeString() {
    final now = DateTime.now();
    final formattedTime = DateFormat.jm().format(now);
    return formattedTime;
  }

  void checkAndResetLastCheckInDate() {
    if (_attendanceController.lastCheckInDate == null ||
        !isSameDay(_attendanceController.lastCheckInDate!,
            _attendanceController.currentDate)) {
      _attendanceController.lastCheckInDate = _attendanceController.currentDate;

      if (GetStorage().read("lastClockOutDate") !=
          _attendanceController.currentDate) {
        setState(() {
          _attendanceController.clockOutTime.value = "00:00";
          _attendanceController.clockInTime.value = "00:00";
        });
      }
    }
  }

  void checkAndResetLastBreakCheckInDate() {
    if (_attendanceController.lastBreakCheckInDate == null ||
        !isSameDay(_attendanceController.lastBreakCheckInDate!,
            _attendanceController.currentDate)) {
      _attendanceController.lastBreakCheckInDate =
          _attendanceController.lastBreakCheckInDate;

      if (GetStorage().read("lastBreakClockOutDate") !=
          _attendanceController.lastBreakCheckInDate) {
        setState(() {
          _attendanceController.breakClockOutTime.value = "00:00";
          _attendanceController.breakClockInTime.value = "00:00";
        });
      }
    }
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Future<void> _nextFollowUpDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dashBoardController.selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != _dashBoardController.selectedDate) {
      setState(() {
        _dashBoardController.selectedDate = picked;
        _dashBoardController.nextFollowupController.text =
            DateFormat('dd/MM/yyyy').format(_dashBoardController.selectedDate!);
      });
    }
  }

  Future<void> fetchLocation() async {
    try {
      print('Fetching location...');
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (position != null) {
        // Save latitude and longitude in storage.

        print("lat +${position.latitude}");
        print("long +${position.longitude}");
        GetStorage().write("lat", position.latitude);
        GetStorage().write("long", position.longitude);

        // Move to the next screen immediately after fetching the location.
        print('Location fetched. Moving to the next screen...');
      } else {
        print('Location data is null.');
      }
    } catch (e) {
      // Handle any errors that occur during location retrieval.
      print('Error fetching location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler:TextScaler.linear( 1.0)),
      child: WillPopScope(
        onWillPop: () => utils.showExitPopup(context),
        child: Scaffold(
          backgroundColor: AppColors.grey1,
          appBar: AppBar(
            backgroundColor: AppColors.appColor,
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
            title: Text(
              'Dashboard',
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: "roboto",
                  fontSize: Get.width / AppFontsSize.appHeaderTextSize),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
          ),
          drawer: CustomDrawer(),
          // bottomNavigationBar: CurvedNavigationBar(
          //   backgroundColor: Colors.transparent,
          //   index: 0,
          //   items: <Widget>[
          //     Image.asset(
          //       'assets/images/tab1.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //     Image.asset(
          //       'assets/images/dash_1.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //     // Image.asset(
          //     //   'assets/images/tab2.png',
          //     //   color: AppColors.dash_1,
          //     //   width: Get.width / 12,
          //     //   height: Get.width / 16,
          //     // ),
          //     // Image.asset(
          //     //   'assets/images/dash_2.png',
          //     //   color: AppColors.dash_1,
          //     //   width: Get.width / 12,
          //     //   height: Get.width / 16,
          //     // ),
          //     Image.asset(
          //       'assets/images/tab5.png',
          //       color: AppColors.dash_1,
          //       width: Get.width / 12,
          //       height: Get.width / 16,
          //     ),
          //   ],
          //   onTap: (index) {
          //     if (index == 0) {
          //       Get.offAll(() => DashBoardScreen());
          //     } else if (index == 1) {
          //       //Get.offAll(() => RequireMentScreen());
          //     }
          //     // else if (index == 2) {
          //     //   Get.offAll(() => PaymentScreen());
          //     // }
          //     // else if (index == 2) {
          //     //   Get.offAll(() => SalesScreen());
          //     // }
          //     else if (index == 2) {
          //      // Get.offAll(() => SiteVisitScreen());
          //     }
          //   },
          // ),
          body: Stack(
            children: [
              Obx(() {
                if (_dashBoardController.isLoading.value) {
                  return displayLoader();
                } else {
                  if (_dashBoardController.currentMonthDashboardModel.isEmpty) {
                    return Center(child: Text('No data'));
                  } else {
                    return ListView.builder(
                      itemCount: _dashBoardController.currentMonthDashboardModel.length,
                      itemBuilder: (context, index) {
                        var item = _dashBoardController.currentMonthDashboardModel[index];

                        _attendanceController.totalComplain = item.data!.complain![0].totalComplain;
                        _attendanceController.todaySolveComplain = item.data!.complain![0].todaySolveComplain;
                        _attendanceController.overdueComplainSolve = item.data!.complain![0].overdueComplainSolve;
                        // _attendanceController.totalService = item.data!.service![0].totalService;
                        // _attendanceController.todaySolveService = item.data!.service![0].todaySolveService;
                        // _attendanceController.over_due_service = item.data!.service![0].overdueServiceSolve;
                        // _attendanceController.assignedService = item.data!.service![0].assignedService;
                        // _attendanceController.inProgress = item.data!.service![0].inProgressService;
                        // _attendanceController.upcomingContractExpiries = item.data!.contract![0].upcomingContractExpiries;
                        _attendanceController.outTime = item.data!.attendance![0].endTime.toString();

                        _attendanceController.inTime =
                            item.data!.attendance![0].startTime.toString();
                        print("_attendanceController.inTime -->${_attendanceController.inTime}");

                        _attendanceController.breakOutTime =
                            item.data!.attendance![0].breakOutTime.toString();
                            item.data!.attendance![0].breakOutTime.toString();

                        _attendanceController.breakInTime =
                            item.data!.attendance![0].breakInTime.toString() ?? "00:00";
                        _attendanceController.updateSwitchStatus();
                        _attendanceController.updateBreakSwitchStatus();

                        print(" Dashboard Data - inTime: ${_attendanceController.inTime}");
                        print(" Dashboard Data - outTime: ${_attendanceController.outTime}");
                        print(" Dashboard Data - breakInTime: ${_attendanceController.breakInTime}");
                        print(" Dashboard Data - breakOutTime: ${_attendanceController.breakOutTime}");
                        print(" Dashboard Data - switchStatus: ${_attendanceController.switchStatus}");
                        return Column(
                          children: [
                            SizedBox(height: Get.height/22,),
                            Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(
                                      left: Get.width / 20,
                                      top: Get.width / 40,
                                      right: Get.width / 20),
                                  child: Column(
                                    children: [
                                      Obx(
                                            () => Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                Colors.grey.withOpacity(0.1),
                                                spreadRadius: 5,
                                                blurRadius: 7,
                                                offset: Offset(0,
                                                    3), // changes position of shadow
                                              ),
                                            ],
                                            borderRadius: BorderRadius.circular(
                                                Get.width / 15),
                                          ),
                                          width: Get.width / 1.1,
                                          height: Get.width / 2.1,
                                          padding: EdgeInsets.only(
                                              left: Get.width / 28,
                                              top: Get.width / 26,
                                              bottom: Get.width / 26),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: 'Attendance',
                                                          style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSiz5,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing: 1.0),
                                                        ),
                                                        TextSpan(
                                                          text: _attendanceController.getAttendanceButtonText(),
                                                          // '${_attendanceController.inTime.toString().isEmpty ||
                                                          //     _attendanceController.outTime.toString().isEmpty ? ' In' : ' Out'}',
                                                          style: TextStyle(
                                                              color: _attendanceController
                                                                  .isClockedIn
                                                                  .value
                                                                  ? AppColors
                                                                  .green
                                                                  : Colors
                                                                  .greenAccent,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              fontSize: Get.width /
                                                                  AppFontsSize
                                                                      .appRegularTextSiz5,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing:
                                                              1.0 // Change to your desired colors
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: Get.width / 4,
                                                  ),
                                                  Switch(
                                                    value: _attendanceController.switchStatus == "enabled",
                                                    onChanged: (value) {
                                                      print(" Switch clicked");
                                                      print(" Before API - inTime: ${_attendanceController.inTime}");
                                                      print(" Before API - outTime: ${_attendanceController.outTime}");
                                                      print(" Before API - switchStatus: ${_attendanceController.switchStatus}");
                                                      _attendanceController.attendanceCall();
                                                      setState(() {});
                                                    },
                                                    activeTrackColor: AppColors.appColor,    // Track color when enabled (ON position)
                                                    inactiveTrackColor: AppColors.grey1,         // Track color when disabled (OFF position)
                                                    activeColor: AppColors.grey1,         // Thumb color when enabled (ON position)
                                                    inactiveThumbColor: AppColors.grey,         // Thumb color when disabled (OFF position)
                                                  )
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/in_time.png',
                                                            width: Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width: Get.width / 85,
                                                          ),
                                                          Text(
                                                            "In Time",
                                                            style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appTitleHeaderTextSize,
                                                              fontFamily:
                                                              "sans-serif",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: Get.width / 10,
                                                          ),
                                                          // Text(
                                                          //   textAlign:
                                                          //       TextAlign.center,
                                                          //   _attendanceController
                                                          //                   .inTime ==
                                                          //               "00:00" ||
                                                          //           _attendanceController
                                                          //               .inTime
                                                          //               .toString()
                                                          //               .isEmpty
                                                          //       ? "00:00"
                                                          //       : "${_attendanceController.inTime.toString()}",
                                                          //   style: TextStyle(
                                                          //     color:
                                                          //         AppColors.black,
                                                          //     fontSize: Get
                                                          //             .width /
                                                          //         AppFontsSize
                                                          //             .appRegularTextSize,
                                                          //     fontFamily:
                                                          //         "roboto",
                                                          //     letterSpacing: 1.0,
                                                          //   ),
                                                          // )
                                                          // For In Time display
                                                          Text(
                                                            (_attendanceController.inTime == null ||
                                                                _attendanceController.inTime.isEmpty ||
                                                                _attendanceController.inTime == "00:00")
                                                                ? "00:00"
                                                                : _attendanceController.inTime.toString(),
                                                            style: TextStyle(
                                                              color: AppColors.black,
                                                              fontSize: Get.width / AppFontsSize.appRegularTextSize,
                                                              fontFamily: "roboto",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  Container(
                                                    width: 0.5,
                                                    height: Get.width / 4,
                                                    color: Colors.grey,
                                                  ),
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/out_time.png',
                                                            width: Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width: Get.width / 85,
                                                          ),
                                                          Text(
                                                            "Out Time",
                                                            style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appTitleHeaderTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: Get.width / 10,
                                                          ),
                                                          if (GetStorage().read(
                                                              "lastClockOutDate") !=
                                                              _attendanceController
                                                                  .currentDate)
                                                            Text(
                                                              _attendanceController
                                                                  .outTime ==
                                                                  "00:00 " ||
                                                                  _attendanceController
                                                                      .outTime
                                                                      .toString()
                                                                      .isEmpty
                                                                  ? "00:00"
                                                                  : "${_attendanceController.outTime.toString()}",
                                                              textAlign: TextAlign
                                                                  .center,
                                                              style: TextStyle(
                                                                color: AppColors
                                                                    .black,
                                                                fontSize: Get
                                                                    .width /
                                                                    AppFontsSize
                                                                        .appRegularTextSize,
                                                                fontFamily:
                                                                "roboto",
                                                                letterSpacing:
                                                                1.0,
                                                              ),
                                                            )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  margin: EdgeInsets.only(
                                      left: Get.width / 20,
                                      top: Get.width / 40,
                                      right: Get.width / 20),
                                  child: Column(
                                    children: [
                                      Obx(
                                            () => Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                Colors.grey.withOpacity(0.1),
                                                spreadRadius: 5,
                                                blurRadius: 7,
                                                offset: Offset(0,
                                                    3), // changes position of shadow
                                              ),
                                            ],
                                            borderRadius: BorderRadius.circular(
                                                Get.width / 15),
                                          ),
                                          width: Get.width / 1.1,
                                          height: Get.width / 2.1,
                                          padding: EdgeInsets.only(
                                              left: Get.width / 28,
                                              top: Get.width / 26,
                                              bottom: Get.width / 26),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: 'Break',
                                                          style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSiz5,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing: 1.0),
                                                        ),
                                                        TextSpan(
                                                          text:_attendanceController.getBreakButtonText(),
                                                          // '${_attendanceController.breakInTime.toString().isEmpty ||
                                                          //     _attendanceController.breakOutTime.toString().isEmpty ? ' Out' : ' In'}',
                                                          style: TextStyle(
                                                              color: _attendanceController
                                                                  .isBreakClockedIn
                                                                  .value
                                                                  ? AppColors
                                                                  .green
                                                                  : Colors
                                                                  .greenAccent,
                                                              fontWeight:
                                                              FontWeight.bold,
                                                              fontSize: Get.width /
                                                                  AppFontsSize
                                                                      .appRegularTextSiz5,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing:
                                                              1.0 // Change to your desired colors
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: Get.width / 2.3,
                                                  ),

                                                  Switch(
                                                    value: _attendanceController.breakSwitchStatus == "enabled",
                                                    onChanged: (value) {
                                                      print(" Break Switch clicked");
                                                      print(" Before API - breakInTime: ${_attendanceController.breakInTime}");
                                                      print(" Before API - breakOutTime: ${_attendanceController.breakOutTime}");
                                                      print(" Before API - breakSwitchStatus: ${_attendanceController.breakSwitchStatus}");
                                                      if (_attendanceController.inTime.toString().isEmpty ||
                                                          _attendanceController.inTime == "00:00") {
                                                        Get.snackbar(
                                                          'Alert',
                                                          "Please clock in first before taking break.",
                                                          colorText: AppColors.white,
                                                          backgroundColor: Colors.redAccent,
                                                          messageText: Text(
                                                            "Please clock in first before taking break.",
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.bold,
                                                              color: AppColors.white,
                                                            ),
                                                          ),
                                                        );
                                                        return;
                                                      }

                                                      // Check if already clocked out for the day
                                                      if (_attendanceController.outTime.toString().isNotEmpty &&
                                                          _attendanceController.outTime != "00:00") {
                                                        Get.snackbar(
                                                          'Alert',
                                                          "You are already clocked out for the day.",
                                                          colorText: AppColors.white,
                                                          backgroundColor: AppColors.appColor,
                                                          messageText: Text(
                                                            "You are already clocked out for the day.",
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.bold,
                                                              color: AppColors.white,
                                                            ),
                                                          ),
                                                        );
                                                        return;
                                                      }
                                                      // Call break attendance API
                                                      _attendanceController.breakAttendanceCall();

                                                      // Force UI refresh
                                                      setState(() {});
                                                    },
                                                    activeTrackColor: _attendanceController.breakSwitchStatus == "enabled"
                                                        ? AppColors.appColor  // Green when enabled
                                                        : AppColors.grey1,        // Grey when disabled
                                                    inactiveTrackColor:AppColors.grey1,
                                                  )
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/in_time.png',
                                                            width: Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width: Get.width / 85,
                                                          ),
                                                          Text(
                                                            "In Time",
                                                            style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appTitleHeaderTextSize,
                                                              fontFamily:
                                                              "sans-serif",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: Get.width / 10,
                                                          ),
                                                          Text(
                                                            textAlign:
                                                            TextAlign.center,
                                                            _attendanceController
                                                                .breakInTime ==
                                                                "00:00" ||
                                                                _attendanceController
                                                                    .breakInTime
                                                                    .toString()
                                                                    .isEmpty
                                                                ? "00:00"
                                                                : "${_attendanceController.breakInTime.toString()}",
                                                            style: TextStyle(
                                                              color:
                                                              AppColors.black,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appRegularTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  Container(
                                                    width: 0.5,
                                                    height: Get.width / 4,
                                                    color: Colors.grey,
                                                  ),
                                                  Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/out_time.png',
                                                            width: Get.width / 12,
                                                            height:
                                                            Get.width / 12,
                                                          ),
                                                          SizedBox(
                                                            width: Get.width / 85,
                                                          ),
                                                          Text(
                                                            "Out Time",
                                                            style: TextStyle(
                                                              color:
                                                              AppColors.grey,
                                                              fontSize: Get
                                                                  .width /
                                                                  AppFontsSize
                                                                      .appTitleHeaderTextSize,
                                                              fontFamily:
                                                              "roboto",
                                                              letterSpacing: 1.0,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: Get.width / 10,
                                                          ),
                                                          if (GetStorage().read(
                                                              "lastBreakClockOutDate") !=
                                                              _attendanceController
                                                                  .currentDate)
                                                            Text(
                                                              _attendanceController
                                                                  .breakOutTime ==
                                                                  "00:00 " ||
                                                                  _attendanceController
                                                                      .breakOutTime
                                                                      .toString()
                                                                      .isEmpty
                                                                  ? "00:00"
                                                                  : "${_attendanceController.breakOutTime.toString()}",
                                                              textAlign: TextAlign
                                                                  .center,
                                                              style: TextStyle(
                                                                color: AppColors
                                                                    .black,
                                                                fontSize: Get
                                                                    .width /
                                                                    AppFontsSize
                                                                        .appRegularTextSize,
                                                                fontFamily:
                                                                "roboto",
                                                                letterSpacing:
                                                                1.0,
                                                              ),
                                                            )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: Get.width/20,),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        child: Card(
                                          elevation: 11,
                                          color: Colors.orange[100],
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.orange,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius: BorderRadius.circular(Get.width / 15),),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                              top: Get.width/55,
                                                left: Get.width / 55,
                                                right: Get.width / 55,
                                                bottom: Get.width / 55),
                                            padding: EdgeInsets.only(
                                                left: Get.width / 55,
                                                top:
                                                Get.width / 8.80),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.totalComplain}",
                                                        style:
                                                        TextStyle(color: AppColors.white,
                                                          fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize3,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "roboto",
                                                          letterSpacing: 1.0,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width:
                                                        Get.width /
                                                            15),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width / 88,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Image.asset(
                                                        'assets/images/dash_1.png',
                                                        color: AppColors
                                                            .white,
                                                        width: Get.width / 12,
                                                        height: Get.width / 16,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Today Pending Complain",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .white,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontSize: Get
                                                              .width /
                                                              20,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),

                                        ),
                                        onTap: () {
                                          Get.to(
                                              ComplainList(
                                                from: "dash",
                                                status: "0",
                                              ));
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                        width: Get.width / 28),
                                    Expanded(
                                      child: GestureDetector(
                                        child: Card(
                                          elevation: 11,
                                          child: Container(
                                            decoration:
                                            BoxDecoration(
                                              color:
                                              Colors.green[200],
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.0,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                right: Get.width / 55,
                                                top: Get.width / 55,
                                                left: Get.width / 55,
                                                bottom: Get.width / 55),
                                            padding:
                                            EdgeInsets.only(
                                                left: Get.width /
                                                    28,
                                                top: Get.width /
                                                    26),
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      15,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.todaySolveComplain}",
                                                        style:
                                                        TextStyle(
                                                          color: AppColors
                                                              .white,
                                                          fontSize: Get
                                                              .width /
                                                              AppFontsSize
                                                                  .appTitleHeaderTextSize3,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width:
                                                        Get.width /
                                                            20),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      99,
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Icon(Icons.comment_bank_outlined,
                                                      color: AppColors.white,
                                                        size: Get.width/11,
                                                      ),
                                                      // child: Image.asset(
                                                      //   'assets/images/tab5.png',
                                                      //   color: AppColors
                                                      //       .white,
                                                      //   width:
                                                      //   Get.width /
                                                      //       11,
                                                      //   height:
                                                      //   Get.width /
                                                      //       16,
                                                      // ),
                                                    ),
                                                    SizedBox(
                                                      width:
                                                      Get.width /
                                                          45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Today Solve Complain",
                                                        style:
                                                        TextStyle(
                                                          color: Colors
                                                              .white,
                                                          fontSize: Get
                                                              .width /
                                                              20,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold,
                                                          fontFamily:
                                                          "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                         color: Colors.green[50],
                                        ),
                                        onTap: () {
                                          Get.to(
                                              ComplainList(
                                                from: "todaySolveComplain",
                                                status: "1",
                                              ));
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: Get.width/20,),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        child: Card(
                                          elevation: 11,
                                          color: Colors.indigo[100],
                                          child: Container(
                                            decoration:
                                            BoxDecoration(
                                              color: Colors.indigo[200],
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(
                                                      0.1),
                                                  spreadRadius: 5,
                                                  blurRadius: 7,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                              borderRadius:
                                              BorderRadius
                                                  .circular(
                                                  Get.width /
                                                      15),
                                            ),
                                            width: Get.width / 5.1,
                                            height: Get.width / 2.3,
                                            margin: EdgeInsets.only(
                                                left: Get.width / 55,
                                                top: Get.width / 55,
                                                right:
                                                Get.width / 55,
                                                bottom:
                                                Get.width / 55),
                                            padding:
                                            EdgeInsets.only(
                                                left:
                                                Get.width /
                                                    28,
                                                top: Get.width /
                                                    26),
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height:
                                                  Get.width /
                                                      15,
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        "${_attendanceController.overdueComplainSolve.toString()}",
                                                        style:
                                                        TextStyle(color: AppColors.white,
                                                          fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize1,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "roboto",
                                                          letterSpacing:
                                                          1.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: Get.width / 60,),
                                                Row(
                                                  children: [
                                                    Container(
                                                      decoration:
                                                      BoxDecoration(),
                                                      child: Icon(Icons.access_alarms_outlined,
                                                        color: AppColors.white,
                                                        size: Get.width/12,
                                                      ),
                                                      // child: Image.asset(
                                                      //   'assets/images/tab5.png',
                                                      //   color: AppColors.cyan,
                                                      //   width: Get.width / 12,
                                                      //   height: Get.width / 16,
                                                      // ),
                                                    ),
                                                    SizedBox(width: Get.width / 45,
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "Overdue Complain ",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: Get.width / 20,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "roboto",
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),

                                        ),
                                        onTap: () {
                                          Get.to(ComplainList(
                                            from: "overDueDateComplain",
                                          ));
                                        },
                                      ),
                                    ),
                                    // SizedBox(
                                    //     width: Get.width / 28),
                                    // Expanded(
                                    //   child: GestureDetector(
                                    //     child: Card(
                                    //       elevation: 11,
                                    //       child: Container(
                                    //         decoration:
                                    //         BoxDecoration(
                                    //           color:
                                    //           Colors.orange,
                                    //           boxShadow: [
                                    //             BoxShadow(
                                    //               color: Colors.grey
                                    //                   .withOpacity(
                                    //                   0.1),
                                    //               spreadRadius: 5,
                                    //               blurRadius: 7,
                                    //               offset: Offset(0,
                                    //                   3), // changes position of shadow
                                    //             ),
                                    //           ],
                                    //           borderRadius:
                                    //           BorderRadius
                                    //               .circular(
                                    //               Get.width /
                                    //                   15),
                                    //         ),
                                    //         width: Get.width / 5.0,
                                    //         height: Get.width / 2.3,
                                    //         margin: EdgeInsets.only(
                                    //             right: Get.width / 55,
                                    //             top: Get.width / 55,
                                    //             left: Get.width / 55,
                                    //             bottom: Get.width / 55),
                                    //         padding:
                                    //         EdgeInsets.only(
                                    //             left: Get.width /
                                    //                 28,
                                    //             top: Get.width /
                                    //                 26),
                                    //         child: Column(
                                    //           children: [
                                    //             SizedBox(
                                    //               height:
                                    //               Get.width /
                                    //                   15,
                                    //             ),
                                    //             Row(
                                    //               mainAxisAlignment:
                                    //               MainAxisAlignment
                                    //                   .center,
                                    //               children: [
                                    //                 Flexible(
                                    //                   child: Text(
                                    //                     "${_attendanceController.assignedService}",
                                    //                     style:
                                    //                     TextStyle(
                                    //                       color: AppColors
                                    //                           .white,
                                    //                       fontSize: Get
                                    //                           .width /
                                    //                           AppFontsSize
                                    //                               .appTitleHeaderTextSize3,
                                    //                       fontWeight:
                                    //                       FontWeight
                                    //                           .bold,
                                    //                       fontFamily:
                                    //                       "roboto",
                                    //                       letterSpacing:
                                    //                       1.0,
                                    //                     ),
                                    //                   ),
                                    //                 ),
                                    //                 SizedBox(
                                    //                     width:
                                    //                     Get.width /
                                    //                         20),
                                    //               ],
                                    //             ),
                                    //             SizedBox(
                                    //               height:
                                    //               Get.width /
                                    //                   99,
                                    //             ),
                                    //             Row(
                                    //               children: [
                                    //                 Container(
                                    //                   decoration:
                                    //                   BoxDecoration(),
                                    //                   child: Icon(Icons.assignment_turned_in,
                                    //                     color: AppColors.white,
                                    //                     size: Get.width/11,
                                    //                   ),
                                    //                   // child: Image.asset(
                                    //                   //   'assets/images/dash_1.png',
                                    //                   //   color: AppColors
                                    //                   //       .white,
                                    //                   //   width:
                                    //                   //   Get.width /
                                    //                   //       11,
                                    //                   //   height:
                                    //                   //   Get.width /
                                    //                   //       16,
                                    //                   // ),
                                    //                 ),
                                    //                 SizedBox(
                                    //                   width:
                                    //                   Get.width /
                                    //                       45,
                                    //                 ),
                                    //                 Flexible(
                                    //                   child: Text(
                                    //                     "Today Assign Service",
                                    //                     style:
                                    //                     TextStyle(
                                    //                       color: Colors
                                    //                           .white,
                                    //                       fontSize: Get
                                    //                           .width /
                                    //                           20,
                                    //                       fontWeight:
                                    //                       FontWeight
                                    //                           .bold,
                                    //                       fontFamily:
                                    //                       "roboto",
                                    //                     ),
                                    //                   ),
                                    //                 )
                                    //               ],
                                    //             ),
                                    //           ],
                                    //         ),
                                    //       ),
                                    //       color: Colors.orange[100],
                                    //     ),
                                    //     onTap: () {
                                    //       Get.to(
                                    //           ServiceListScreen(
                                    //             from: "todayPendingService",
                                    //             status: "2",
                                    //           ));
                                    //     },
                                    //   ),
                                    // ),
                                  ],
                                ),
                                SizedBox(height: Get.width/20,),
                                // Row(
                                //   children: [
                                //     Expanded(
                                //       child: GestureDetector(
                                //         child: Card(
                                //           elevation: 11,
                                //           color: Colors.green[50],
                                //           child: Container(
                                //             decoration: BoxDecoration(
                                //               color: Colors.green[200],
                                //               boxShadow: [
                                //                 BoxShadow(
                                //                   color: Colors.grey
                                //                       .withOpacity(0.1),
                                //                   spreadRadius: 5,
                                //                   blurRadius: 7,
                                //                   offset: Offset(0,
                                //                       3), // changes position of shadow
                                //                 ),
                                //               ],
                                //               borderRadius: BorderRadius.circular(Get.width / 15),),
                                //             width: Get.width / 5.0,
                                //             height: Get.width / 2.3,
                                //             margin: EdgeInsets.only(
                                //                 top: Get.width/55,
                                //                 left: Get.width / 55,
                                //                 right: Get.width / 55,
                                //                 bottom: Get.width / 55),
                                //             padding: EdgeInsets.only(
                                //                 left: Get.width / 55,
                                //                 top:
                                //                 Get.width / 8.80),
                                //             child: Column(
                                //               children: [
                                //                 Row(
                                //                   mainAxisAlignment: MainAxisAlignment.center,
                                //                   children: [
                                //                     Flexible(
                                //                       child: Text(
                                //                         "${_attendanceController.todaySolveService}",
                                //                         style:
                                //                         TextStyle(color: AppColors.white,
                                //                           fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize3,
                                //                           fontWeight: FontWeight.bold,
                                //                           fontFamily: "roboto",
                                //                           letterSpacing: 1.0,
                                //                         ),
                                //                       ),
                                //                     ),
                                //                     SizedBox(
                                //                         width:
                                //                         Get.width /
                                //                             15),
                                //                   ],
                                //                 ),
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width / 88,
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Container(
                                //                       decoration:
                                //                       BoxDecoration(),
                                //                       child: Icon(Icons.comment_bank_outlined,
                                //                         color: AppColors.white,
                                //                         size: Get.width/11,
                                //                       ),
                                //                       // child: Image.asset(
                                //                       //   'assets/images/dash_1.png',
                                //                       //   color: AppColors
                                //                       //       .white,
                                //                       //   width: Get.width / 12,
                                //                       //   height: Get.width / 16,
                                //                       // ),
                                //                     ),
                                //                     SizedBox(
                                //                       width:
                                //                       Get.width /
                                //                           45,
                                //                     ),
                                //                     Flexible(
                                //                       child: Text(
                                //                         "Today Solve Service",
                                //                         style:
                                //                         TextStyle(
                                //                           color: Colors
                                //                               .white,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontSize: Get
                                //                               .width /
                                //                               20,
                                //                           fontFamily:
                                //                           "roboto",
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ),
                                //
                                //         ),
                                //         onTap: () {
                                //           Get.to(
                                //               ServiceListScreen(
                                //                 from: "todaySolveService",
                                //                 status: "4",
                                //               ));
                                //         },
                                //       ),
                                //     ),
                                //     SizedBox(
                                //         width: Get.width / 28),
                                //     Expanded(
                                //       child: GestureDetector(
                                //         child: Card(
                                //           elevation: 11,
                                //           child: Container(
                                //             decoration:
                                //             BoxDecoration(
                                //               color:
                                //               Colors.indigo[200],
                                //               boxShadow: [
                                //                 BoxShadow(
                                //                   color: Colors.grey
                                //                       .withOpacity(
                                //                       0.1),
                                //                   spreadRadius: 5,
                                //                   blurRadius: 7,
                                //                   offset: Offset(0,
                                //                       3), // changes position of shadow
                                //                 ),
                                //               ],
                                //               borderRadius:
                                //               BorderRadius
                                //                   .circular(
                                //                   Get.width /
                                //                       15),
                                //             ),
                                //             width: Get.width / 5.0,
                                //             height: Get.width / 2.3,
                                //             margin: EdgeInsets.only(
                                //                 right: Get.width / 55,
                                //                 top: Get.width / 55,
                                //                 left: Get.width / 55,
                                //                 bottom: Get.width / 55),
                                //             padding:
                                //             EdgeInsets.only(
                                //                 left: Get.width /
                                //                     28,
                                //                 top: Get.width /
                                //                     26),
                                //             child: Column(
                                //               children: [
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       15,
                                //                 ),
                                //                 Row(
                                //                   mainAxisAlignment:
                                //                   MainAxisAlignment
                                //                       .center,
                                //                   children: [
                                //                     Flexible(
                                //                       child: Text(
                                //                         "${_attendanceController.over_due_service}",
                                //                         style:
                                //                         TextStyle(
                                //                           color: AppColors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               AppFontsSize
                                //                                   .appTitleHeaderTextSize3,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                           letterSpacing:
                                //                           1.0,
                                //                         ),
                                //                       ),
                                //                     ),
                                //                     SizedBox(
                                //                         width:
                                //                         Get.width /
                                //                             20),
                                //                   ],
                                //                 ),
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       99,
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Container(
                                //                       decoration:
                                //                       BoxDecoration(),
                                //                       child: Icon(Icons.access_alarms_outlined,
                                //                         color: AppColors.white,
                                //                         size: Get.width/11,
                                //                       ),
                                //                       // child: Image.asset(
                                //                       //   'assets/images/tab5.png',
                                //                       //   color: AppColors
                                //                       //       .white,
                                //                       //   width:
                                //                       //   Get.width /
                                //                       //       11,
                                //                       //   height:
                                //                       //   Get.width /
                                //                       //       16,
                                //                       // ),
                                //                     ),
                                //                     SizedBox(
                                //                       width:
                                //                       Get.width /
                                //                           45,
                                //                     ),
                                //                     Flexible(
                                //                       child: Text(
                                //                         "Overdue Service ",
                                //                         style:
                                //                         TextStyle(
                                //                           color: Colors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               20,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ),
                                //           color: Colors.indigo[100],
                                //         ),
                                //         onTap: () {
                                //           Get.to(
                                //               ServiceListScreen(
                                //                 from: "overdueService",
                                //                 status: "1",
                                //               ));
                                //         },
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // SizedBox(height: Get.width/20,),
                                // Row(
                                //   children: [
                                //     Card(
                                //       child:  GestureDetector(
                                //         child: Card(
                                //           elevation: 11,
                                //           child: Container(
                                //             decoration:
                                //             BoxDecoration(
                                //               color:
                                //               Colors.blue[300],
                                //               boxShadow: [
                                //                 BoxShadow(
                                //                   color: Colors.grey
                                //                       .withOpacity(
                                //                       0.1),
                                //                   spreadRadius: 5,
                                //                   blurRadius: 7,
                                //                   offset: Offset(0,
                                //                       3), // changes position of shadow
                                //                 ),
                                //               ],
                                //               borderRadius:
                                //               BorderRadius
                                //                   .circular(
                                //                   Get.width /
                                //                       15),
                                //             ),
                                //             width: Get.width / 1.1,
                                //             height: Get.width / 2.3,
                                //             margin: EdgeInsets.only(
                                //                 right: Get.width / 55,
                                //                 top: Get.width / 55,
                                //                 left: Get.width / 55,
                                //                 bottom: Get.width / 55),
                                //             padding:
                                //             EdgeInsets.only(
                                //                 left: Get.width /
                                //                     28,
                                //                 top: Get.width /
                                //                     26),
                                //             child: Column(
                                //               children: [
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       15,
                                //                 ),
                                //                 Row(
                                //                   mainAxisAlignment: MainAxisAlignment.center,
                                //                   children: [
                                //                     Flexible(
                                //                       child: Text(
                                //                         "${_attendanceController.inProgress}",
                                //                         style:
                                //                         TextStyle(
                                //                           color: AppColors.white,
                                //                           fontSize: Get.width / AppFontsSize.appTitleHeaderTextSize3,
                                //                           fontWeight: FontWeight.bold,
                                //                           fontFamily: "roboto",
                                //                           letterSpacing:
                                //                           1.0,
                                //                         ),
                                //                       ),
                                //                     ),
                                //                     SizedBox(
                                //                         width:
                                //                         Get.width /
                                //                             20),
                                //                   ],
                                //                 ),
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       99,
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Container(
                                //                       decoration:
                                //                       BoxDecoration(),
                                //                       child: Icon(Icons.run_circle_outlined,
                                //                         color: AppColors.white,
                                //                         size: Get.width/11,
                                //                       ),
                                //                       // child: Image.asset(
                                //                       //   'assets/images/dash_1.png',
                                //                       //   color: AppColors
                                //                       //       .white,
                                //                       //   width:
                                //                       //   Get.width /
                                //                       //       11,
                                //                       //   height:
                                //                       //   Get.width /
                                //                       //       16,
                                //                       // ),
                                //                     ),
                                //                     SizedBox(
                                //                       width:
                                //                       Get.width /
                                //                           45,
                                //                     ),
                                //                     Flexible(
                                //                       child: Text(
                                //                         "Today InProgress Service",
                                //                         style:
                                //                         TextStyle(
                                //                           color: Colors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               20,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ),
                                //           color: Colors.blue[100],
                                //         ),
                                //         onTap: () {
                                //           Get.to(
                                //               ServiceListScreen(
                                //                 from: "todayPendingService",
                                //                 status: "3",
                                //               ));
                                //         },
                                //       ),
                                //       elevation: 11,
                                //       color: Colors.indigo[50],
                                //     ),
                                //     // SizedBox(
                                //     //     width: Get.width / 28),
                                //     // Expanded(
                                //     //   child: GestureDetector(
                                //     //     child: Container(
                                //     //       decoration:
                                //     //       BoxDecoration(
                                //     //         boxShadow: [
                                //     //           BoxShadow(
                                //     //             color: Colors.grey
                                //     //                 .withOpacity(
                                //     //                 0.1),
                                //     //             spreadRadius: 5,
                                //     //             blurRadius: 7,
                                //     //             offset: Offset(0,
                                //     //                 3), // changes position of shadow
                                //     //           ),
                                //     //         ],
                                //     //         color:
                                //     //         AppColors.white,
                                //     //         borderRadius:
                                //     //         BorderRadius
                                //     //             .circular(
                                //     //             Get.width /
                                //     //                 15),
                                //     //       ),
                                //     //       width: Get.width / 5.0,
                                //     //       height: Get.width / 2.3,
                                //     //       margin: EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width / 28,
                                //     //           right:
                                //     //           Get.width / 28,
                                //     //           bottom:
                                //     //           Get.width / 26),
                                //     //       padding:
                                //     //       EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width /
                                //     //               28,
                                //     //           top: Get.width /
                                //     //               26),
                                //     //       child: Column(
                                //     //         children: [
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 28,
                                //     //           ),
                                //     //           Row(
                                //     //             mainAxisAlignment:
                                //     //             MainAxisAlignment
                                //     //                 .center,
                                //     //             children: [
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "${_attendanceController.over_due_followup.toString()}",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: AppColors
                                //     //                         .dash_4,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appTitleHeaderTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                     letterSpacing:
                                //     //                     1.0,
                                //     //                   ),
                                //     //                 ),
                                //     //               ),
                                //     //             ],
                                //     //           ),
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 10,
                                //     //           ),
                                //     //           Row(
                                //     //             children: [
                                //     //               Container(
                                //     //                 decoration:
                                //     //                 BoxDecoration(),
                                //     //                 child: Image
                                //     //                     .asset(
                                //     //                   'assets/images/tab5.png',
                                //     //                   color:
                                //     //                   AppColors
                                //     //                       .cyan,
                                //     //                   width:
                                //     //                   Get.width /
                                //     //                       12,
                                //     //                   height:
                                //     //                   Get.width /
                                //     //                       16,
                                //     //                 ),
                                //     //               ),
                                //     //               SizedBox(
                                //     //                 width:
                                //     //                 Get.width /
                                //     //                     45,
                                //     //               ),
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "Over Due Visit Follow Up",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: Colors
                                //     //                         .black,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appRegularTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                   ),
                                //     //                 ),
                                //     //               )
                                //     //             ],
                                //     //           ),
                                //     //         ],
                                //     //       ),
                                //     //     ),
                                //     //     onTap: () {
                                //     //
                                //     //       Get.to(leadListScreen(from: "over_due_lead_follow",));
                                //     //     },
                                //     //   ),
                                //     // ),
                                //   ],
                                // ),
                                // if(GetStorage().read("UserType")=="1")
                                // Row(
                                //   children: [
                                //     Card(
                                //       child:  GestureDetector(
                                //         child: Card(
                                //           elevation: 11,
                                //           child: Container(
                                //             decoration:
                                //             BoxDecoration(
                                //               color:
                                //               Colors.orange,
                                //               boxShadow: [
                                //                 BoxShadow(
                                //                   color: Colors.grey
                                //                       .withOpacity(
                                //                       0.1),
                                //                   spreadRadius: 5,
                                //                   blurRadius: 7,
                                //                   offset: Offset(0,
                                //                       3), // changes position of shadow
                                //                 ),
                                //               ],
                                //               borderRadius:
                                //               BorderRadius
                                //                   .circular(
                                //                   Get.width /
                                //                       15),
                                //             ),
                                //             width: Get.width / 1.1,
                                //             height: Get.width / 2.3,
                                //             margin: EdgeInsets.only(
                                //                 right: Get.width / 55,
                                //                 top: Get.width / 55,
                                //                 left: Get.width / 55,
                                //                 bottom: Get.width / 55),
                                //             padding:
                                //             EdgeInsets.only(
                                //                 left: Get.width /
                                //                     28,
                                //                 top: Get.width /
                                //                     26),
                                //             child: Column(
                                //               children: [
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       15,
                                //                 ),
                                //                 Row(
                                //                   mainAxisAlignment: MainAxisAlignment.center,
                                //                   children: [
                                //                     Flexible(
                                //                       child: Text(
                                //                         "${_attendanceController.totalService}",
                                //                         style:
                                //                         TextStyle(
                                //                           color: AppColors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               AppFontsSize
                                //                                   .appTitleHeaderTextSize3,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                           letterSpacing:
                                //                           1.0,
                                //                         ),
                                //                       ),
                                //                     ),
                                //                     SizedBox(
                                //                         width:
                                //                         Get.width /
                                //                             20),
                                //                   ],
                                //                 ),
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       99,
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Container(
                                //                       decoration:
                                //                       BoxDecoration(),
                                //                       child: Icon(Icons.next_plan_rounded,
                                //                         color: AppColors.white,
                                //                         size: Get.width/11,
                                //                       ),
                                //                       // child: Image.asset(
                                //                       //   'assets/images/dash_1.png',
                                //                       //   color: AppColors
                                //                       //       .white,
                                //                       //   width:
                                //                       //   Get.width /
                                //                       //       11,
                                //                       //   height:
                                //                       //   Get.width /
                                //                       //       16,
                                //                       // ),
                                //                     ),
                                //                     SizedBox(
                                //                       width:
                                //                       Get.width /
                                //                           45,
                                //                     ),
                                //                     Flexible(
                                //                       child: Text(
                                //                         "Today Planned Service",
                                //                         style:
                                //                         TextStyle(
                                //                           color: Colors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               20,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ),
                                //           color: Colors.orange[100],
                                //         ),
                                //         onTap: () {
                                //           Get.to(
                                //               ServiceListScreen(
                                //                 from: "todayPendingService",
                                //                 status: "1",
                                //               ));
                                //         },
                                //       ),
                                //       elevation: 11,
                                //       color: Colors.indigo[50],
                                //     ),
                                //     // SizedBox(
                                //     //     width: Get.width / 28),
                                //     // Expanded(
                                //     //   child: GestureDetector(
                                //     //     child: Container(
                                //     //       decoration:
                                //     //       BoxDecoration(
                                //     //         boxShadow: [
                                //     //           BoxShadow(
                                //     //             color: Colors.grey
                                //     //                 .withOpacity(
                                //     //                 0.1),
                                //     //             spreadRadius: 5,
                                //     //             blurRadius: 7,
                                //     //             offset: Offset(0,
                                //     //                 3), // changes position of shadow
                                //     //           ),
                                //     //         ],
                                //     //         color:
                                //     //         AppColors.white,
                                //     //         borderRadius:
                                //     //         BorderRadius
                                //     //             .circular(
                                //     //             Get.width /
                                //     //                 15),
                                //     //       ),
                                //     //       width: Get.width / 5.0,
                                //     //       height: Get.width / 2.3,
                                //     //       margin: EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width / 28,
                                //     //           right:
                                //     //           Get.width / 28,
                                //     //           bottom:
                                //     //           Get.width / 26),
                                //     //       padding:
                                //     //       EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width /
                                //     //               28,
                                //     //           top: Get.width /
                                //     //               26),
                                //     //       child: Column(
                                //     //         children: [
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 28,
                                //     //           ),
                                //     //           Row(
                                //     //             mainAxisAlignment:
                                //     //             MainAxisAlignment
                                //     //                 .center,
                                //     //             children: [
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "${_attendanceController.over_due_followup.toString()}",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: AppColors
                                //     //                         .dash_4,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appTitleHeaderTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                     letterSpacing:
                                //     //                     1.0,
                                //     //                   ),
                                //     //                 ),
                                //     //               ),
                                //     //             ],
                                //     //           ),
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 10,
                                //     //           ),
                                //     //           Row(
                                //     //             children: [
                                //     //               Container(
                                //     //                 decoration:
                                //     //                 BoxDecoration(),
                                //     //                 child: Image
                                //     //                     .asset(
                                //     //                   'assets/images/tab5.png',
                                //     //                   color:
                                //     //                   AppColors
                                //     //                       .cyan,
                                //     //                   width:
                                //     //                   Get.width /
                                //     //                       12,
                                //     //                   height:
                                //     //                   Get.width /
                                //     //                       16,
                                //     //                 ),
                                //     //               ),
                                //     //               SizedBox(
                                //     //                 width:
                                //     //                 Get.width /
                                //     //                     45,
                                //     //               ),
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "Over Due Visit Follow Up",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: Colors
                                //     //                         .black,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appRegularTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                   ),
                                //     //                 ),
                                //     //               )
                                //     //             ],
                                //     //           ),
                                //     //         ],
                                //     //       ),
                                //     //     ),
                                //     //     onTap: () {
                                //     //
                                //     //       Get.to(leadListScreen(from: "over_due_lead_follow",));
                                //     //     },
                                //     //   ),
                                //     // ),
                                //   ],
                                // ),
                                // Row(
                                //   children: [
                                //     Card(
                                //       child:  GestureDetector(
                                //         child: Card(
                                //           elevation: 11,
                                //           child: Container(
                                //             decoration:
                                //             BoxDecoration(
                                //               color:
                                //               Colors.indigo.shade300,
                                //               boxShadow: [
                                //                 BoxShadow(
                                //                   color: Colors.grey
                                //                       .withOpacity(
                                //                       0.1),
                                //                   spreadRadius: 5,
                                //                   blurRadius: 7,
                                //                   offset: Offset(0,
                                //                       3), // changes position of shadow
                                //                 ),
                                //               ],
                                //               borderRadius:
                                //               BorderRadius
                                //                   .circular(
                                //                   Get.width /
                                //                       15),
                                //             ),
                                //             width: Get.width / 1.1,
                                //             height: Get.width / 2.3,
                                //             margin: EdgeInsets.only(
                                //                 right: Get.width / 55,
                                //                 top: Get.width / 55,
                                //                 left: Get.width / 55,
                                //                 bottom: Get.width / 55),
                                //             padding:
                                //             EdgeInsets.only(
                                //                 left: Get.width /
                                //                     28,
                                //                 top: Get.width /
                                //                     26),
                                //             child: Column(
                                //               children: [
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       15,
                                //                 ),
                                //                 Row(
                                //                   mainAxisAlignment: MainAxisAlignment.center,
                                //                   children: [
                                //                     Flexible(
                                //                       child: Text(
                                //                         "${_attendanceController.upcomingContractExpiries}",
                                //                         style:
                                //                         TextStyle(
                                //                           color: AppColors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               AppFontsSize
                                //                                   .appTitleHeaderTextSize3,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                           letterSpacing:
                                //                           1.0,
                                //                         ),
                                //                       ),
                                //                     ),
                                //                     SizedBox(
                                //                         width:
                                //                         Get.width /
                                //                             20),
                                //                   ],
                                //                 ),
                                //                 SizedBox(
                                //                   height:
                                //                   Get.width /
                                //                       99,
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Container(
                                //                       decoration:
                                //                       BoxDecoration(),
                                //                       child: Icon(Icons.upcoming,
                                //                         color: AppColors.white,
                                //                         size: Get.width/11,
                                //                       ),
                                //                       // child: Image.asset(
                                //                       //   'assets/images/dash_1.png',
                                //                       //   color: AppColors
                                //                       //       .white,
                                //                       //   width:
                                //                       //   Get.width /
                                //                       //       11,
                                //                       //   height:
                                //                       //   Get.width /
                                //                       //       16,
                                //                       // ),
                                //                     ),
                                //                     SizedBox(
                                //                       width:
                                //                       Get.width /
                                //                           45,
                                //                     ),
                                //                     Flexible(
                                //                       child: Text(
                                //                         "Upcoming Contract Expiries",
                                //                         style:
                                //                         TextStyle(
                                //                           color: Colors
                                //                               .white,
                                //                           fontSize: Get
                                //                               .width /
                                //                               20,
                                //                           fontWeight:
                                //                           FontWeight
                                //                               .bold,
                                //                           fontFamily:
                                //                           "roboto",
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //           ),
                                //           color: Colors.deepPurple[100],
                                //         ),
                                //         onTap: () {
                                //           Get.to(
                                //               ContractRegistrationList(
                                //                  from:"dash",
                                //                 // status: "1",
                                //               ));
                                //         },
                                //       ),
                                //       elevation: 11,
                                //       color: Colors.indigo[50],
                                //     ),
                                //     // SizedBox(
                                //     //     width: Get.width / 28),
                                //     // Expanded(
                                //     //   child: GestureDetector(
                                //     //     child: Container(
                                //     //       decoration:
                                //     //       BoxDecoration(
                                //     //         boxShadow: [
                                //     //           BoxShadow(
                                //     //             color: Colors.grey
                                //     //                 .withOpacity(
                                //     //                 0.1),
                                //     //             spreadRadius: 5,
                                //     //             blurRadius: 7,
                                //     //             offset: Offset(0,
                                //     //                 3), // changes position of shadow
                                //     //           ),
                                //     //         ],
                                //     //         color:
                                //     //         AppColors.white,
                                //     //         borderRadius:
                                //     //         BorderRadius
                                //     //             .circular(
                                //     //             Get.width /
                                //     //                 15),
                                //     //       ),
                                //     //       width: Get.width / 5.0,
                                //     //       height: Get.width / 2.3,
                                //     //       margin: EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width / 28,
                                //     //           right:
                                //     //           Get.width / 28,
                                //     //           bottom:
                                //     //           Get.width / 26),
                                //     //       padding:
                                //     //       EdgeInsets.only(
                                //     //           left:
                                //     //           Get.width /
                                //     //               28,
                                //     //           top: Get.width /
                                //     //               26),
                                //     //       child: Column(
                                //     //         children: [
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 28,
                                //     //           ),
                                //     //           Row(
                                //     //             mainAxisAlignment:
                                //     //             MainAxisAlignment
                                //     //                 .center,
                                //     //             children: [
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "${_attendanceController.over_due_followup.toString()}",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: AppColors
                                //     //                         .dash_4,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appTitleHeaderTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                     letterSpacing:
                                //     //                     1.0,
                                //     //                   ),
                                //     //                 ),
                                //     //               ),
                                //     //             ],
                                //     //           ),
                                //     //           SizedBox(
                                //     //             height:
                                //     //             Get.width /
                                //     //                 10,
                                //     //           ),
                                //     //           Row(
                                //     //             children: [
                                //     //               Container(
                                //     //                 decoration:
                                //     //                 BoxDecoration(),
                                //     //                 child: Image
                                //     //                     .asset(
                                //     //                   'assets/images/tab5.png',
                                //     //                   color:
                                //     //                   AppColors
                                //     //                       .cyan,
                                //     //                   width:
                                //     //                   Get.width /
                                //     //                       12,
                                //     //                   height:
                                //     //                   Get.width /
                                //     //                       16,
                                //     //                 ),
                                //     //               ),
                                //     //               SizedBox(
                                //     //                 width:
                                //     //                 Get.width /
                                //     //                     45,
                                //     //               ),
                                //     //               Flexible(
                                //     //                 child: Text(
                                //     //                   "Over Due Visit Follow Up",
                                //     //                   style:
                                //     //                   TextStyle(
                                //     //                     color: Colors
                                //     //                         .black,
                                //     //                     fontSize: Get
                                //     //                         .width /
                                //     //                         AppFontsSize
                                //     //                             .appRegularTextSize1,
                                //     //                     fontWeight:
                                //     //                     FontWeight
                                //     //                         .bold,
                                //     //                     fontFamily:
                                //     //                     "roboto",
                                //     //                   ),
                                //     //                 ),
                                //     //               )
                                //     //             ],
                                //     //           ),
                                //     //         ],
                                //     //       ),
                                //     //     ),
                                //     //     onTap: () {
                                //     //
                                //     //       Get.to(leadListScreen(from: "over_due_lead_follow",));
                                //     //     },
                                //     //   ),
                                //     // ),
                                //   ],
                                // ),
                              ],
                            ),

                          ],
                        );
                      },
                    );
                  }
                }
              }),
              Obx(() => _dashBoardController.isLoading.value
                  ? displayLoader()
                  : Container()),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
