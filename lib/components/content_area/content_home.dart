// import 'package:flutter_svg/svg.dart';

import 'package:flutter_svg/svg.dart';

import '../../general_exports.dart';

class ContentHome extends StatelessWidget {
  ContentHome({super.key});
  final BottomNavController bottomController = Get.put(BottomNavController());
  final ChangeParamContentAndNextPage change = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageContentController>(
      builder: (HomePageContentController controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(
                top: DEVICE_HEIGHT * 0.01,
                left: DEVICE_WIDTH * 0.01,
              ),
              child: Container(
                height: DEVICE_HEIGHT * 0.57,
                child: ListView.builder(
                  itemCount: controller.todaySchedule.length,
                  itemBuilder: (BuildContext context, int index) {
                    if (index == 0) {
                      return Container(
                        margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.04),
                        padding: EdgeInsets.symmetric(
                          horizontal: DEVICE_WIDTH * 0.05,
                          vertical: DEVICE_HEIGHT * 0.025,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(22, 3, 134, 205),
                          borderRadius: BorderRadius.circular(
                            DEVICE_HEIGHT * 0.034,
                          ),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: const Color(
                                0xFFDADADA,
                              ).withValues(alpha: 0.5),
                              offset: const Offset(0, 2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  margin: const EdgeInsets.only(top: 1),
                                  child: CustomText(
                                    text: 'speed_notificion'.tr,
                                    fontSize: 12,
                                    type: CustomTextType.title,
                                    color: const Color(AppColors.colorTextBlue),
                                  ),
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.01),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                      width: DEVICE_WIDTH * 0.50,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Row(
                                            children: <Widget>[
                                              Container(
                                                width: DEVICE_WIDTH * 0.03,
                                                height: DEVICE_HEIGHT * 0.017,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    AppColors.colorCircle,
                                                  ),
                                                  border: Border.all(
                                                    color: const Color(
                                                      AppColors
                                                          .colorWhiteSelectedType,
                                                    ),
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                ),
                                              ),
                                              SizedBox(
                                                width: DEVICE_WIDTH * 0.025,
                                              ),
                                              CustomText(
                                                text: 'success_reservation'.tr,
                                                fontSize: 10,
                                                type: CustomTextType.title,
                                                color: const Color(
                                                  AppColors.colorLineAndText,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SvgPicture.asset(
                                            iconUploadStatusIcon,
                                            width: 17,
                                            height: 17,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: DEVICE_HEIGHT * 0.013),
                                    Container(
                                      width: DEVICE_WIDTH * 0.50,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Row(
                                            children: <Widget>[
                                              Container(
                                                width: DEVICE_WIDTH * 0.03,
                                                height: DEVICE_HEIGHT * 0.017,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    AppColors.colorCircle,
                                                  ),
                                                  border: Border.all(
                                                    color: const Color(
                                                      AppColors
                                                          .colorWhiteSelectedType,
                                                    ),
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                ),
                                              ),
                                              SizedBox(
                                                width: DEVICE_WIDTH * 0.025,
                                              ),
                                              CustomText(
                                                text:
                                                    'success_update_reservation'
                                                        .tr,
                                                fontSize: 10,
                                                type: CustomTextType.title,
                                                color: const Color(
                                                  AppColors.colorLineAndText,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SvgPicture.asset(
                                            iconRotate,
                                            width: 17,
                                            height: 17,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Container(
                                  margin: const EdgeInsets.only(left: 5),
                                  child: SvgPicture.asset(
                                    iconNotification,
                                    // ignore: deprecated_member_use
                                    color: const Color(
                                      AppColors.colorLineAndText,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Btn(
                                  size: 14,
                                  customWidth: 0.25,
                                  onPressed: () {
                                    // change.goToComponentHeader = 'Prescription';
                                    // change.update();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromRGBO(
                                      0,
                                      123,
                                      189,
                                      0.76,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: DEVICE_HEIGHT * 0.02,
                                    ),
                                  ),
                                  text: 'more'.tr,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Container(
                        margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.04),
                        padding: EdgeInsets.symmetric(
                          horizontal: DEVICE_WIDTH * 0.05,
                          vertical: DEVICE_HEIGHT * 0.025,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(AppColors.colorWhiteSelectedType),
                          borderRadius: BorderRadius.circular(
                            DEVICE_HEIGHT * 0.034,
                          ),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: const Color(
                                0xFFDADADA,
                              ).withValues(alpha: 0.5),
                              offset: const Offset(0, 2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  margin: const EdgeInsets.only(top: 1),
                                  child: CustomText(
                                    text: controller
                                        .todaySchedule[index]['title'],
                                    fontSize: 12,
                                    type: CustomTextType.title,
                                    color: const Color(AppColors.colorTextBlue),
                                  ),
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.01),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    CustomText(
                                      text: controller
                                          .todaySchedule[index]['startDays'],
                                      fontSize: 10,
                                      type: CustomTextType.title,
                                      color: const Color(
                                        AppColors.colorLineAndText,
                                      ),
                                    ),
                                    SizedBox(height: DEVICE_HEIGHT * 0.009),
                                    CustomText(
                                      text:
                                        controller.todaySchedule[index]['number_cases'] == null ? ''
                                        :controller.todaySchedule[index]['number_cases'] == 0 ? 'لا يوجد حالات'
                                          :'${'today_number_cases'.tr} ${controller.todaySchedule[index]['number_cases']} ${'case'.tr}',
                                      fontSize: 10,
                                      type: CustomTextType.title,
                                      color: const Color(
                                        AppColors.colorLineAndText,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Container(
                                  margin: const EdgeInsets.only(left: 5),
                                  child: SvgPicture.asset(
                                    controller.todaySchedule[index]['icon'],
                                    width: 37,
                                    height: 26,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Btn(
                                  size: 14,
                                  customWidth: 0.25,
                                  onPressed: () {
                                    // ignore: always_specify_types
                                    final selectedItem =
                                        controller.todaySchedule[index];
                                    if (selectedItem['title'] ==
                                        'today_schedule'.tr) {
                                      // if (controller.listToday.isNotEmpty) {
                                      controller.listTodayRequest().then((_) {
                                        change.selectedReception.value =
                                            selectedItem;
                                        change.changeSelectedCaseIndex(index);
                                        bottomController
                                                .selectedIndexBottomNav
                                                .value =
                                            1;
                                        change.changeComponent('mySessions');
                                        bottomController.update();
                                      });
                                    } else if (selectedItem['title'] ==
                                        'week_schedule'.tr) {
                                      // if (controller.listToday.isNotEmpty) {
                                      controller.thisWeek().then((_) {
                                        change.selectedReception.value =
                                            selectedItem;
                                        change.changeSelectedCaseIndex(index);
                                        bottomController
                                                .selectedIndexBottomNav
                                                .value =
                                            1;
                                        change.changeComponent('mySessions');
                                        bottomController.update();
                                      });
                                    } else {
                                      change.selectedReception.value =
                                          selectedItem;
                                      change.changeSelectedCaseIndex(index);
                                      bottomController
                                              .selectedIndexBottomNav
                                              .value =
                                          1;
                                      change.changeComponent('mySessions');
                                      bottomController.update();
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromRGBO(
                                      0,
                                      123,
                                      189,
                                      0.76,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      vertical: DEVICE_HEIGHT * 0.02,
                                    ),
                                  ),
                                  text: controller
                                      .todaySchedule[index]['textBtn'],
                                ),
                                // Btn(
                                //   size: 14,
                                //   customWidth: 0.25,
                                //   onPressed: () {
                                //     final selectedItem =
                                //         controller.todaySchedule[index];

                                //     change.selectedReception.value =
                                //         selectedItem;

                                //     change.changeSelectedCaseIndex(index);
                                //     bottomController
                                //             .selectedIndexBottomNav
                                //             .value =
                                //         1;
                                //     change.changeComponent('mySessions');
                                //     bottomController.update();
                                //   },
                                //   style: ElevatedButton.styleFrom(
                                //     backgroundColor: const Color.fromRGBO(
                                //       0,
                                //       123,
                                //       189,
                                //       0.76,
                                //     ),
                                //     padding: EdgeInsets.symmetric(
                                //       vertical: DEVICE_HEIGHT * 0.02,
                                //     ),
                                //   ),
                                //   text: controller
                                //       .todaySchedule[index]['textBtn'],
                                // ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
