import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../controller/login_controller.dart';
import '../map/employee_list_screen.dart';
import '../map/google_map_screen.dart';
import '../ui/authitication/change_password_screen.dart';
import '../ui/complain/complain_List.dart';
import '../ui/dashboard/dashbaord_screen.dart';
import '../ui/service/service_list.dart';
import '../ui/service_map/service_employee_list_screen.dart';
import '../ui/service_map/service_google_map_screen.dart';
import '../ui/user_profile/user_profile_screen.dart';
import 'app_colors.dart';
import 'app_font_size.dart';
import 'utils.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  UserLoginController _userLoginController = Get.put(UserLoginController());

  Utils utils = Utils();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _userLoginController.getUserProfileCall();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: ListTileTheme(
              textColor: Colors.black,
              iconColor: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // padding: EdgeInsets.zero,
                children: [
                  GetStorage().read("image") == "" ||
                          GetStorage().read("image") == null
                      ? GestureDetector(
                          onTap: () {
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: Get.width / 20),
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  height: Get.width / 3.5,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
                                  child: Icon(
                                    size: Get.width / 22,
                                    Icons.edit,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            //  Navigate to the profile screen
                            Get.to(UserProfileScreen());
                          },
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 50.0,
                                backgroundImage: NetworkImage(
                                  GetStorage().read("image"),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 18.0,
                                  backgroundColor: AppColors.appColor,
                                  child: Icon(
                                    size: Get.width / 22,
                                    Icons.edit,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  Container(
                    child: Text(
                      "${GetStorage().read('name')}",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: "roboto",
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontSize: Get.width / AppFontsSize.appHeaderTextSize),
                    ),
                  ),
                  SizedBox(
                    height: Get.width / 28,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(DashBoardScreen());
                    },
                    child: Container(
                      decoration: BoxDecoration(color: AppColors.appColor),
                      padding: EdgeInsets.all(Get.width / 35),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.home,
                            color: AppColors.white,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Home',
                            style: TextStyle(
                              color: AppColors.white,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                  ExpansionTile(
                    leading: Icon(Icons.menu, color: AppColors.black),
                    title: Text(
                      'Services',
                      style: TextStyle(
                        color: AppColors.black,
                        fontFamily: "roboto",
                        fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      ),
                    ),
                    children: [



                      ListTile(
                        contentPadding: EdgeInsets.only(left: Get.width / 12),
                        leading: Icon(Icons.miscellaneous_services_outlined,
                            color: AppColors.black, size: Get.width/18),
                        title: Text(
                          'Service Registration',
                          style: TextStyle(
                            color: AppColors.black,
                            fontFamily: "roboto",
                            fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(() => ServiceListScreen());
                        },
                      ),
                      /// Complain Registration
                      ListTile(
                        contentPadding: EdgeInsets.only(left: Get.width / 12),
                        leading: Icon(Icons.report_problem, color: AppColors.black, size: Get.width/18),
                        title: Text(
                          'Complain Registration',
                          style: TextStyle(
                            color: AppColors.black,
                            fontFamily: "roboto",
                            fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          Get.to(() => ComplainList());
                        },
                      ),


                      // Divider(color: AppColors.grey, thickness: 0.5),
                    ],
                  ),


                  ExpansionTile(
                    leading: Icon(Icons.menu, color: AppColors.black),
                    title: Text("Employee Location",
                      style: TextStyle(
                        color: AppColors.black,
                        fontFamily: "roboto",
                        fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      ),
                    ),
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.only(left: Get.width / 12),
                        leading: Icon(Icons.location_on, color: AppColors.black, size: Get.width/18),
                        title: Text(
                          'Employee Route Tracking',
                          style: TextStyle(
                            color: AppColors.black,
                            fontFamily: "roboto",
                            fontSize: Get.width / AppFontsSize.appRegularTextSize,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          if (GetStorage().read("UserType") == "1")
                          {
                            Get.offAll(SelectEmployee());
                          } else {
                            Get.offAll(RouteMap());
                          }
                        },
                      ),

                      // /// Contract Registration
                      // ListTile(
                      //   contentPadding: EdgeInsets.only(left: Get.width / 12),
                      //   leading: Icon(Icons.location_history_outlined,
                      //       color: AppColors.black, size: Get.width/18),
                      //   title: Text(
                      //     'Service Employee Tracking',
                      //     style: TextStyle(
                      //       color: AppColors.black,
                      //       fontFamily: "roboto",
                      //       fontSize: Get.width / AppFontsSize.appRegularTextSize,
                      //     ),
                      //   ),
                      //   onTap: () {
                      //     Navigator.pop(context);
                      //     if (GetStorage().read("UserType") == "1")
                      //     {
                      //       Get.offAll(ServiceEmployeeListScreen());
                      //     } else {
                      //       Get.offAll(ServiceGoogleMapScreen());
                      //     }
                      //   },
                      // ),

                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.offAll(ChangePasswordScreen());
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.password,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'Change Password',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: () {
                      utils.showLogOutDialog(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Get.width / 45),
                      child: Row(
                        children: [
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Icon(
                            Icons.logout,
                            color: AppColors.black,
                          ),
                          SizedBox(
                            width: Get.width / 28,
                          ),
                          Text(
                            'LogOut',
                            style: TextStyle(
                              color: AppColors.black,
                              fontFamily: "roboto",
                              fontSize:
                                  Get.width / AppFontsSize.appRegularTextSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: AppColors.grey,
                    thickness: 0.5,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
