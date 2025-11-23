import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class MySessions extends StatelessWidget {
  MySessions({required this.scheduleIndex, super.key});
  final int scheduleIndex;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageContentController>(
      builder: (HomePageContentController controller) {
        final Map<String, dynamic> data =
            controller.todaySchedule[scheduleIndex];

        final String titleText = data['title'];
        final String dateText = '';
        controller
            .expandedDays
            .entries
            .firstWhere(
              (MapEntry<String, bool> entry) => entry.value == true,
              // ignore: always_specify_types
              orElse: () => const MapEntry('', false),
            );

        // if (expandedDayEntry.value == true && expandedDayEntry.key.isNotEmpty) {
        //   titleText = expandedDayEntry.key;

        //   final Map<String, Object> filteredCase =
        //       (data['cases'] as List<Map<String, Object>>).firstWhere(
        //         (Map<String, Object> c) =>
        //             c['dayOrWeeks'] == expandedDayEntry.key,
        //         orElse: () => <String, Object>{},
        //       );

        //   if (filteredCase.isNotEmpty && filteredCase['date'] != null) {
        //     dateText = filteredCase['date'] as String;
        //   }
        // }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(
                top: DEVICE_HEIGHT * 0.01,
                left: DEVICE_WIDTH * 0.01,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CustomText(
                        text: titleText,
                        fontSize: 18,
                        type: CustomTextType.title,
                        color: const Color(AppColors.colorLineAndText),
                      ),
                      SizedBox(width: DEVICE_WIDTH * 0.02),
                      SvgPicture.asset(iconAppointments, width: 23, height: 23),
                      if (controller.expandedDays.values.any((bool v) => v))
                        SizedBox(width: DEVICE_WIDTH * 0.02)
                      else
                        const SizedBox.shrink(),
                      if (controller.expandedDays.values.any((bool v) => v))
                        CustomText(
                          text: dateText,
                          fontSize: 14,
                          type: CustomTextType.title,
                          color: const Color(AppColors.colorDays),
                        )
                      else
                        const SizedBox.shrink(),
                    ],
                  ),
                  if (controller.expandedDays.values.any((bool v) => v))
                    SizedBox(width: DEVICE_WIDTH * 0.035),
                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: DEVICE_WIDTH * 0.02,
                    ),
                    child: SizedBox(
                      height: DEVICE_HEIGHT * 0.55,
                      child: controller.listToday.isNotEmpty
                          ? ListView.builder(
                              itemCount: controller.listToday.length,
                              itemBuilder: (BuildContext context, int index) {
                                final Map<String, dynamic> caseData =
                                    controller.listToday[index]
                                        as Map<String, dynamic>;
                                return Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.only(
                                        bottom: DEVICE_HEIGHT * 0.035,
                                      ),
                                      padding: EdgeInsets.all(
                                        DEVICE_WIDTH * 0.034,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          AppColors.colorLastReception,
                                        ),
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
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          CustomText(
                                            text:
                                                controller
                                                    .listToday[index]?['ss'] ??
                                                'test',
                                            fontSize: 14,
                                            type: CustomTextType.title,
                                            color: const Color(
                                              AppColors.colorTextBlue,
                                            ),
                                          ),
                                          SizedBox(
                                            height: DEVICE_HEIGHT * 0.025,
                                          ),
                                          SizedBox(
                                            height: DEVICE_HEIGHT * 0.01,
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Image.network(
                                                    controller
                                                            .listToday[index]?['doctorCard']?['imageUrl'] ??
                                                        '',
                                                    width: DEVICE_WIDTH * 0.2,
                                                    height:
                                                        DEVICE_HEIGHT * 0.12,
                                                    fit: BoxFit.cover,
                                                    errorBuilder:
                                                        (
                                                          BuildContext context,
                                                          Object error,
                                                          StackTrace?
                                                          stackTrace,
                                                        ) {
                                                          return Image.asset(
                                                            imageDoctor,
                                                            width:
                                                                DEVICE_WIDTH *
                                                                0.2,
                                                            height:
                                                                DEVICE_HEIGHT *
                                                                0.12,
                                                            fit: BoxFit.cover,
                                                          );
                                                        },
                                                  ),
                                                  SizedBox(
                                                    width: DEVICE_WIDTH * 0.018,
                                                  ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          top: 3,
                                                        ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .baseline,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: <Widget>[
                                                            CustomText(
                                                              text:
                                                                  controller
                                                                      .listToday[index]?['doctorCard']?['name'] ??
                                                                  'name',
                                                              fontSize: 12,
                                                              type:
                                                                  CustomTextType
                                                                      .title,
                                                              color: const Color(
                                                                AppColors
                                                                    .colorLineAndText,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width:
                                                                  DEVICE_WIDTH *
                                                                  0.01,
                                                            ),
                                                            SvgPicture.asset(
                                                              iconOneUser,
                                                              width: 14,
                                                              height: 14,
                                                            ),
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .baseline,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: <Widget>[
                                                            CustomText(
                                                              text:
                                                                  controller
                                                                      .listToday[index]?['session']?['start'] ??
                                                                  'time',
                                                              fontSize: 11,
                                                              type:
                                                                  CustomTextType
                                                                      .title,
                                                              color: const Color(
                                                                AppColors
                                                                    .colorTextSkep,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width:
                                                                  DEVICE_WIDTH *
                                                                  0.01,
                                                            ),
                                                            SvgPicture.asset(
                                                              iconTime,
                                                              width: 14,
                                                              height: 14,
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          height:
                                                              DEVICE_HEIGHT *
                                                              0.01,
                                                        ),
                                                        CustomText(
                                                          text:
                                                              controller
                                                                  .listToday[index]?['status'] ??
                                                              'status',
                                                          fontSize: 12,
                                                          type: CustomTextType
                                                              .title,
                                                          color: const Color(
                                                            AppColors
                                                                .colorLineAndText,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Btn(
                                                isLoading:
                                                    controller
                                                        .isLoadingMap[controller
                                                        .listToday[index]?['id']] ??
                                                    false,
                                                type:
                                                    CustomTextType.styleButton,
                                                size: 12,
                                                customWidth: 0.32,
                                                onPressed: () {
                                                  controller.myConfirm(
                                                    controller
                                                        .listToday[index]?['id'],
                                                  );
                                                },
                                                text: 'confirm_otp'.tr,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: DEVICE_HEIGHT * 0.01,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: <Widget>[
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  border: Border.all(
                                                    color: const Color(
                                                      AppColors
                                                          .colorLineAndText,
                                                    ),
                                                  ),
                                                ),
                                                child: Btn(
                                                  isLoading:
                                                      controller.isLoading,
                                                  type: CustomTextType
                                                      .styleButton,
                                                  colorText: const Color(
                                                    AppColors.colorLineAndText,
                                                  ),
                                                  icon: iconPostponement,
                                                  size: 12,
                                                  customWidth: 0.3,
                                                  onPressed: () {
                                                    timedialog(
                                                      caseData: caseData,
                                                      context: context,
                                                    );
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: const Color(
                                                      AppColors
                                                          .colorWhiteSelectedType,
                                                    ),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          vertical:
                                                              DEVICE_HEIGHT *
                                                              0.002,
                                                        ),
                                                  ),
                                                  text: 'postponement'.tr,
                                                  colorIcon: const Color(
                                                    AppColors.colorLineAndText,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 14),
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  border: Border.all(
                                                    color: const Color.fromRGBO(
                                                      128,
                                                      128,
                                                      128,
                                                      0.85,
                                                    ),
                                                  ),
                                                ),
                                                child: Btn(
                                                  type: CustomTextType
                                                      .styleButton,
                                                  colorText:
                                                      const Color.fromRGBO(
                                                        128,
                                                        128,
                                                        128,
                                                        0.85,
                                                      ),
                                                  icon: iconDelete,
                                                  isLoading:
                                                      controller.isLoading,
                                                  size: 12,
                                                  customWidth: 0.3,
                                                  onPressed: () {
                                                    _RemoveDialog(
                                                      controller: controller,
                                                      context,
                                                      id: controller
                                                          .listToday[index]?['id'],
                                                      scheduleIndex,
                                                      caseData: caseData,
                                                    );
                                                  },
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: const Color(
                                                      AppColors
                                                          .colorWhiteSelectedType,
                                                    ),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          vertical:
                                                              DEVICE_HEIGHT *
                                                              0.002,
                                                        ),
                                                  ),
                                                  text: 'remove'.tr,
                                                  colorIcon:
                                                      const Color.fromRGBO(
                                                        128,
                                                        128,
                                                        128,
                                                        0.85,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          // else
                                          // const SizedBox(),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            )
                          : Center(
                              child: CustomText(
                                text: 'dont_have_times_today'.tr,
                                fontSize: 14,
                                type: CustomTextType.title,
                                color: Colors.grey,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// ignore: non_constant_identifier_names
void _RemoveDialog(
  BuildContext context,
  int scheduleIndex, {
  required HomePageContentController controller,
  required Map<String, dynamic> caseData, int? id,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: const Color(AppColors.colorPointerborder),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            GestureDetector(
              child: SvgPicture.asset(iconClose),
              onTap: () {
                Get.back();
              },
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.025),
            Align(
              child: CustomText(
                textAlign: TextAlign.center,
                text: 'are_you_sure'.tr,
                fontSize: 16,
                type: CustomTextType.title,
                color: const Color(AppColors.colorLineAndText),
              ),
            ),
          ],
        ),
        content: CustomText(
          text: 'can_you_postponement'.tr,
          fontSize: 14,
          type: CustomTextType.title,
          color: const Color(AppColors.colorTitleDoppler),
        ),
        actions: <Widget>[
          Row(
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Btn(
                  type: CustomTextType.styleButton,
                  colorText: const Color(AppColors.colorWhiteSelectedType),
                  icon: iconPostponement,
                  size: 12,
                  customWidth: 0.3,
                  onPressed: () {
                    Get.put(MySessionsController());
                    final MySessionsController controllerSessions = Get.find();
                    controllerSessions.saveDateWithDay(
                      caseData['id'],
                      caseData['sessionId'],
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(AppColors.colorLineAndText),
                    padding: EdgeInsets.symmetric(
                      vertical: DEVICE_HEIGHT * 0.002,
                    ),
                  ),
                  text: 'postponement'.tr,
                  colorIcon: const Color(AppColors.colorWhiteSelectedType),
                ),
              ),
              SizedBox(width: DEVICE_WIDTH * 0.04),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: const Color(AppColors.colorRed)),
                ),
                child: GetBuilder<HomePageContentController>(
                  builder: (HomePageContentController controller) {
                    return Btn(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          AppColors.colorWhiteSelectedType,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: DEVICE_HEIGHT * 0.002,
                        ),
                      ),
                      type: CustomTextType.styleButton,
                      colorText: const Color(AppColors.colorRed),
                      size: 12,
                      customWidth: 0.3,
                      isLoading: controller.isLoadingRemove,
                      onPressed: () async {
                        if (id == null) {
                          return;
                        }
                        await controller.removeTime(
                          context,
                          id,
                          'success_remove'.tr,
                        );
                      },
                      text: 'confirm_remove'.tr,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

void timedialog({
  required Map<String, dynamic> caseData,
  required BuildContext context,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: const Color(AppColors.colorPointerborder),
        content: GetBuilder<MySessionsController>(
          init: MySessionsController(),
          builder: (MySessionsController controller) {
            controller.selectConditionByCase(caseData);
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  GestureDetector(
                    child: SvgPicture.asset(iconClose),
                    onTap: () {
                      Get.back();
                    },
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: DEVICE_WIDTH * 0.02,
                    ),
                    width: DEVICE_WIDTH * 0.8,
                    child: Column(
                      children: <Widget>[
                        Text('ID: ${caseData['id']}'),
                        SizedBox(height: DEVICE_HEIGHT * 0.025),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            CustomText(
                              text: 'timetable'.tr,
                              type: CustomTextType.title,
                              fontSize: 14,
                              color: const Color(AppColors.colorSelectDropDown),
                            ),
                            GestureDetector(
                              onTap: () => controller.pickDate(context),
                              child: Row(
                                children: <Widget>[
                                  CustomText(
                                    text: controller.selectedMonthName.tr,
                                    type: CustomTextType.title,
                                    fontSize: 14,
                                    color: const Color(
                                      AppColors.colorNameSpecialization,
                                    ),
                                  ),
                                  SizedBox(width: DEVICE_WIDTH * 0.01),
                                  SvgPicture.asset(
                                    iconDown,
                                    width: 20,
                                    height: 20,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.02),
                        SizedBox(
                          height: DEVICE_HEIGHT * 0.09,
                          child: ListView.builder(
                            itemCount: controller.weekDays.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, int index) {
                              final WeekDay day = controller.weekDays[index];
                              final bool isAvailable = day.isAvailable;
                              final bool isSelected =
                                  controller.selectedDayIndex == index;
                              return Padding(
                                padding: EdgeInsets.only(
                                  left: DEVICE_HEIGHT * 0.022,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    if (isAvailable) {
                                      controller.selectDay(index);
                                    }
                                  },
                                  child: Container(
                                    width: 80,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: isSelected
                                          ? const Color(
                                              AppColors.colorLineAndText,
                                            )
                                          : (isAvailable
                                                ? const Color(
                                                    AppColors
                                                        .colorWhiteSelectedType,
                                                  )
                                                : const Color.fromARGB(
                                                    24,
                                                    144,
                                                    144,
                                                    147,
                                                  )),
                                      boxShadow: <BoxShadow>[
                                        if (isSelected || isAvailable)
                                          BoxShadow(
                                            color: const Color(
                                              0xFFD8DADC,
                                            ).withValues(alpha: 0.4),
                                            blurRadius: 6,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 2),
                                          )
                                        else
                                          BoxShadow(
                                            color: const Color(
                                              0xFFD8DADC,
                                            ).withValues(alpha: 0),
                                            blurRadius: 6,
                                            spreadRadius: 2,
                                            offset: const Offset(0, 2),
                                          ),
                                      ],
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        CustomText(
                                          text: day.dayName,
                                          type: CustomTextType.title,
                                          fontSize: 13,
                                          color: isSelected
                                              ? const Color(
                                                  AppColors
                                                      .colorWhiteSelectedType,
                                                )
                                              : (isAvailable
                                                    ? const Color(
                                                        AppColors
                                                            .colorLineAndText,
                                                      )
                                                    : const Color.fromARGB(
                                                        57,
                                                        0,
                                                        0,
                                                        0,
                                                      )),
                                        ),
                                        SizedBox(height: DEVICE_HEIGHT * 0.007),
                                        CustomText(
                                          text: '${day.date}',
                                          type: CustomTextType.title,
                                          fontSize: 24,
                                          color: isSelected
                                              ? const Color(
                                                  AppColors
                                                      .colorWhiteSelectedType,
                                                )
                                              : (isAvailable
                                                    ? const Color.fromARGB(
                                                        186,
                                                        0,
                                                        0,
                                                        0,
                                                      )
                                                    : const Color.fromARGB(
                                                        57,
                                                        0,
                                                        0,
                                                        0,
                                                      )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.025),
                  SizedBox(
                    height: DEVICE_HEIGHT * 0.15,
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: DEVICE_WIDTH * 0.04,
                        runSpacing: DEVICE_HEIGHT * 0.013,
                        children:
                            (controller.availableTimes
                                    as List<Map<String, dynamic>>)
                                .expand<Widget>((Map<String, dynamic> time) {
                                  // ignore: always_specify_types
                                  final List times = time['times'] as List;
                                  // ignore: always_specify_types
                                  return times.map<Widget>((timeItem) {
                                    return GestureDetector(
                                      onTap: () {
                                        controller.selectedTime =
                                            timeItem['time'];
                                        controller.update();
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: DEVICE_WIDTH * 0.3,
                                        decoration: BoxDecoration(
                                          color:
                                              controller.selectedTime ==
                                                  timeItem['time']
                                              ? const Color(
                                                  AppColors.colorLineAndText,
                                                )
                                              : const Color.fromRGBO(
                                                  171,
                                                  211,
                                                  233,
                                                  0.50,
                                                ),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: DEVICE_WIDTH * 0.033,
                                          vertical: DEVICE_HEIGHT * 0.013,
                                        ),
                                        child: CustomText(
                                          text: timeItem['time'],
                                          type: CustomTextType.title,
                                          fontSize: 10,
                                          color:
                                              controller.selectedTime ==
                                                  timeItem['time']
                                              ? Colors.white
                                              : const Color(
                                                  AppColors.colorLineAndText,
                                                ),
                                        ),
                                      ),
                                    );
                                  }).toList();
                                })
                                .toList(),
                      ),
                    ),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.05),
                  Align(
                    child: Btn(
                      isLoading: controller.isLoadingPonement,
                      type: CustomTextType.styleButton,
                      onPressed: () {
                        controller.saveDateWithDay(
                          caseData['id'],
                          caseData['sessionId'],
                        );
                      },
                      text: 'postponement'.tr,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}
