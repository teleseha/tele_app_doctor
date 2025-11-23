import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class Appointments extends StatelessWidget {
  const Appointments({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppointmentsController>(
      init: AppointmentsController(),
      builder: (AppointmentsController controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(vertical: DEVICE_HEIGHT * 0.075),
              child: Column(
                children: <Widget>[
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Logo(),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.14),
                  Container(
                    alignment: Alignment.center,
                    child: CustomText(
                      text: 'create_account'.tr,
                      type: CustomTextType.title,
                      fontSize: 24,
                      color: const Color(AppColors.colorTextBlue),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(height: DEVICE_HEIGHT * 0.035),
                      SizedBox(
                        width: DEVICE_WIDTH,
                        child: Stack(
                          children: <Widget>[
                            Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: DEVICE_WIDTH * 0.11,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  SizedBox(height: DEVICE_HEIGHT * 0.012),
                                  Container(
                                    height: DEVICE_HEIGHT * 0.047,
                                    width: DEVICE_WIDTH,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      // ignore: always_specify_types
                                      children: List.generate(controller.tabs.length, (
                                        int index,
                                      ) {
                                        final bool isActive =
                                            index == controller.isSelected;
                                        return Row(
                                          children: <Widget>[
                                            InkWell(
                                              onTap: () {
                                                controller.isSelected = index;
                                                controller.update();
                                              },
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: <Widget>[
                                                  CustomText(
                                                    text:
                                                        controller.tabs[index],
                                                    fontSize: 14,
                                                    type: CustomTextType.title,
                                                    color: isActive
                                                        ? const Color(
                                                            AppColors
                                                                .colorLineAndText,
                                                          )
                                                        : const Color(
                                                            AppColors
                                                                .colorNameSpecialization,
                                                          ),
                                                  ),
                                                  SizedBox(
                                                    height:
                                                        DEVICE_HEIGHT * 0.012,
                                                  ),
                                                  AnimatedContainer(
                                                    duration: const Duration(
                                                      milliseconds: 150,
                                                    ),
                                                    curve: Curves.easeInOut,
                                                    height:
                                                        DEVICE_HEIGHT * 0.0025,
                                                    width: isActive
                                                        ? controller
                                                              .calculateWidth(
                                                                controller
                                                                    .tabs[index],
                                                              )
                                                        : 0,
                                                    decoration: BoxDecoration(
                                                      color: isActive
                                                          ? const Color(
                                                              AppColors
                                                                  .colorLineAndText,
                                                            )
                                                          : const Color(
                                                              AppColors
                                                                  .colorNameSpecialization,
                                                            ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            3,
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 1,
                              child: Container(
                                height: DEVICE_HEIGHT * 0.001,
                                width: DEVICE_WIDTH,
                                color: const Color.fromARGB(78, 128, 128, 31),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: DEVICE_HEIGHT * 0.04),
                      Column(
                        children: <Widget>[
                          SizedBox(height: DEVICE_HEIGHT * 0.04),
                          if (controller.isSelected == 0)
                            nonRepeatingAppointments(context)
                          else
                            appointmentsAreRepeated(context),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget nonRepeatingAppointments(BuildContext context) {
  return GetBuilder<AppointmentsController>(
    builder: (AppointmentsController controller) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: DEVICE_WIDTH * 0.040),
        child: Column(
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CustomInput(
                  radius: 15,
                  onTap: () {
                    controller.pickDate(context);
                  },
                  readOnly: true,
                  title: 'date'.tr,
                  hint: '08/27',
                  controller: controller.dateController,
                  showValidMessage: controller.showdateStepThreeControllerError,
                  textIsValid: 'is_valid_enter_age'.tr,
                  widthContainer: 0.44,
                  sizespace: 0.019,
                  colorLabel: AppColors.colorLineAndText,
                  keyboardType: TextInputType.text,
                  suffixIconPath: iconDate,
                ),
                SizedBox(width: DEVICE_WIDTH * 0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomText(
                      text: 'day'.tr,
                      type: CustomTextType.title,
                      fontSize: 16,
                      color: const Color(AppColors.colorLineAndText),
                    ),
                    SizedBox(height: DEVICE_HEIGHT * 0.021),
                    Container(
                      width: DEVICE_WIDTH * 0.42,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(AppColors.colorWhite),
                          width: 0.8,
                        ),
                        borderRadius: BorderRadius.circular(15),
                        color: const Color(AppColors.colorWhiteSelectedType),
                      ),
                      child: DropdownButton<String>(
                        value: controller.selectedValue,
                        underline: const SizedBox(),
                        isExpanded: true,
                        padding: EdgeInsets.symmetric(
                          horizontal: DEVICE_WIDTH * 0.03,
                          vertical: DEVICE_HEIGHT * 0.011,
                        ),
                        icon: SvgPicture.asset(iconArrawList),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            controller.updateSelected(newValue.toString());
                          }
                        },
                        items: controller.listDays
                            .map<DropdownMenuItem<String>>(
                              (String value) => DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    if (controller.showDayError)
                      CustomText(
                        text: 'fro_or_to_field'.tr,
                        type: CustomTextType.title,
                        fontSize: 11,
                        color: const Color(AppColors.colorError),
                      ),
                  ],
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.015),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomInput(
                      title: 'from'.tr,
                      hint: 'start_seccion'.tr,
                      controller: controller.fromController,
                      showValidMessage: controller.showFromError,
                      textIsValid: 'fro_or_to_field'.tr,
                      colorLabel: AppColors.colorLineAndText,
                      keyboardType: TextInputType.datetime,
                      bottomSpacing: DEVICE_HEIGHT * 0.0,
                      widthContainer: 0.44,
                      sizespace: DEVICE_HEIGHT * 0.000023,
                    ),
                  ],
                ),
                SizedBox(width: DEVICE_WIDTH * 0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomInput(
                      title: 'to'.tr,
                      hint: 'end_seccion'.tr,
                      controller: controller.toController,
                      showValidMessage: controller.showToError,
                      textIsValid: 'fro_or_to_field'.tr,
                      colorLabel: AppColors.colorLineAndText,
                      keyboardType: TextInputType.datetime,
                      bottomSpacing: DEVICE_HEIGHT * 0.0,
                      sizespace: DEVICE_HEIGHT * 0.000023,
                      widthContainer: 0.44,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.05),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CustomInput(
                  widthContainer: 0.9,
                  title: 'number_of_cases'.tr,
                  hint: 'write_number_of_cases'.tr,
                  controller: controller.numberController,
                  showValidMessage: controller.showNumberError,
                  textIsValid: 'number_of_cases_field'.tr,
                  colorLabel: AppColors.colorLineAndText,
                  keyboardType: TextInputType.number,
                  bottomSpacing: DEVICE_HEIGHT * 0.0,
                  sizespace: DEVICE_HEIGHT * 0.000023,
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.06),
            Align(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    color: const Color(AppColors.colorLineAndText),
                  ),
                ),
                child: Btn(
                  size: 14,
                  colorText: const Color(AppColors.colorLineAndText),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      AppColors.colorWhiteSelectedType,
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: DEVICE_HEIGHT * 0.02,
                    ),
                  ),
                  onPressed: () {
                    controller.createAppointments();
                  },
                  isLoading: controller.isLoading,
                  text: 'create'.tr,
                ),
              ),
            ),
            // if (controller.isShowCard)
            // Column(
            //   children: <Widget>[
            //     SizedBox(height: DEVICE_HEIGHT * 0.06),
            //     Container(
            //       height: DEVICE_HEIGHT * 0.001,
            //       width: DEVICE_WIDTH,
            //       color: const Color.fromARGB(78, 128, 128, 31),
            //     ),
            //     SizedBox(height: DEVICE_HEIGHT * 0.06),
            //     ListView.builder(
            //       shrinkWrap: true,
            //       physics: const NeverScrollableScrollPhysics(),
            //       itemCount: controller.appointments.length,
            //       itemBuilder: (BuildContext context, int index) {
            //         final Map<String, dynamic> appointment =
            //             controller.appointments[index];
            //         return Container(
            //           padding: const EdgeInsets.all(20),
            //           width: DEVICE_WIDTH * 0.88,
            //           margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.034),
            //           decoration: BoxDecoration(
            //             borderRadius: BorderRadius.circular(20),
            //             color: const Color(AppColors.colorWhiteSelectedType),
            //             boxShadow: <BoxShadow>[
            //               const BoxShadow(
            //                 color: Color.fromARGB(88, 189, 189, 189),
            //                 blurRadius: 5,
            //               ),
            //             ],
            //           ),
            //           child: Column(
            //             children: <Widget>[
            //               Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                 children: <Widget>[
            //                   Row(
            //                     children: <Widget>[
            //                       CustomText(
            //                         text: '${index + 1}. ',
            //                         type: CustomTextType.title,
            //                         fontSize: 16,
            //                         color: const Color(
            //                           AppColors.colorLineAndText,
            //                         ),
            //                       ),
            //                       CustomText(
            //                         text: appointment['days'],
            //                         type: CustomTextType.title,
            //                         fontSize: 16,
            //                         color: const Color(
            //                           AppColors.colorLineAndText,
            //                         ),
            //                       ),
            //                     ],
            //                   ),
            //                   GestureDetector(
            //                     onTap: () {
            //                       controller.deleteAppointment(index);
            //                     },
            //                     child: SvgPicture.asset(
            //                       iconClose,
            //                       width: 10,
            //                       height: 10,
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //               SizedBox(height: DEVICE_HEIGHT * 0.02),
            //               Container(
            //                 width: DEVICE_WIDTH,
            //                 margin: EdgeInsets.symmetric(
            //                   horizontal: DEVICE_WIDTH * 0.04,
            //                 ),
            //                 child: Column(
            //                   children: <Widget>[
            //                     Row(
            //                       mainAxisAlignment:
            //                           MainAxisAlignment.spaceBetween,
            //                       children: <Widget>[
            //                         Row(
            //                           children: <Widget>[
            //                             CustomText(
            //                               text: 'from'.tr,
            //                               type: CustomTextType.title,
            //                               fontSize: 16,
            //                               color: const Color(
            //                                 AppColors.colorLineAndText,
            //                               ),
            //                             ),
            //                             const SizedBox(width: 10),
            //                             Container(
            //                               width: 66,
            //                               height: DEVICE_HEIGHT * 0.05,
            //                               decoration: BoxDecoration(
            //                                 borderRadius:
            //                                     BorderRadius.circular(10),
            //                                 border: Border.all(
            //                                   color: const Color(
            //                                     AppColors.colorEndChat,
            //                                   ),
            //                                 ),
            //                               ),
            //                               child: Center(
            //                                 child: TextField(
            //                                   controller: controller
            //                                       .fromControllerUpdate[index],
            //                                   readOnly: !controller.isEditing,
            //                                   textAlign: TextAlign.center,
            //                                   keyboardAppearance:
            //                                       Brightness.light,
            //                                   keyboardType:
            //                                       TextInputType.number,
            //                                   decoration: InputDecoration(
            //                                     isCollapsed: true,
            //                                     border: InputBorder.none,
            //                                     hintText: appointment['from'],
            //                                     hintStyle: TextStyle(
            //                                       fontFamily: 'Cairo',
            //                                       fontSize: 14,
            //                                       fontStyle: FontStyle.normal,
            //                                       fontWeight: FontWeight.w400,
            //                                       color: const Color(
            //                                         AppColors.colorHintText,
            //                                       ).withValues(alpha: 20),
            //                                     ),
            //                                   ),
            //                                 ),
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                         Row(
            //                           children: <Widget>[
            //                             CustomText(
            //                               text: 'to'.tr,
            //                               type: CustomTextType.title,
            //                               fontSize: 16,
            //                               color: const Color(
            //                                 AppColors.colorLineAndText,
            //                               ),
            //                             ),
            //                             const SizedBox(width: 10),
            //                             Container(
            //                               width: 66,
            //                               height: DEVICE_HEIGHT * 0.05,
            //                               decoration: BoxDecoration(
            //                                 borderRadius:
            //                                     BorderRadius.circular(10),
            //                                 border: Border.all(
            //                                   color: const Color(
            //                                     AppColors.colorEndChat,
            //                                   ),
            //                                 ),
            //                               ),
            //                               child: Center(
            //                                 child: TextField(
            //                                   controller: controller
            //                                       .toControllerUpdate[index],
            //                                   readOnly: !controller.isEditing,
            //                                   textAlign: TextAlign.center,
            //                                   keyboardAppearance:
            //                                       Brightness.light,
            //                                   keyboardType:
            //                                       TextInputType.number,
            //                                   decoration: InputDecoration(
            //                                     isCollapsed: true,
            //                                     border: InputBorder.none,
            //                                     hintText: appointment['to'],
            //                                     hintStyle: TextStyle(
            //                                       fontFamily: 'Cairo',
            //                                       fontSize: 14,
            //                                       fontStyle: FontStyle.normal,
            //                                       fontWeight: FontWeight.w400,
            //                                       color: const Color(
            //                                         AppColors.colorHintText,
            //                                       ).withValues(alpha: 20),
            //                                     ),
            //                                   ),
            //                                 ),
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ],
            //                     ),
            //                     SizedBox(height: DEVICE_HEIGHT * 0.03),
            //                     Row(
            //                       mainAxisAlignment:
            //                           MainAxisAlignment.spaceBetween,
            //                       children: <Widget>[
            //                         CustomText(
            //                           text: 'number_of_cases'.tr,
            //                           type: CustomTextType.title,
            //                           fontSize: 16,
            //                           color: const Color(
            //                             AppColors.colorLineAndText,
            //                           ),
            //                         ),
            //                         Container(
            //                           width: 66,
            //                           height: DEVICE_HEIGHT * 0.05,
            //                           decoration: BoxDecoration(
            //                             borderRadius: BorderRadius.circular(
            //                               10,
            //                             ),
            //                             border: Border.all(
            //                               color: const Color(
            //                                 AppColors.colorEndChat,
            //                               ),
            //                             ),
            //                           ),
            //                           child: Center(
            //                             child: TextField(
            //                               controller: controller
            //                                   .numberControllerUpdate[index],
            //                               readOnly: !controller.isEditing,
            //                               textAlign: TextAlign.center,
            //                               keyboardAppearance:
            //                                   Brightness.light,
            //                               keyboardType: TextInputType.number,
            //                               decoration: InputDecoration(
            //                                 isCollapsed: true,
            //                                 border: InputBorder.none,
            //                                 hintText: appointment['number'],
            //                                 hintStyle: TextStyle(
            //                                   fontFamily: 'Cairo',
            //                                   fontSize: 14,
            //                                   fontStyle: FontStyle.normal,
            //                                   fontWeight: FontWeight.w400,
            //                                   color: const Color(
            //                                     AppColors.colorHintText,
            //                                   ).withValues(alpha: 20),
            //                                 ),
            //                               ),
            //                             ),
            //                           ),
            //                         ),
            //                       ],
            //                     ),
            //                     SizedBox(height: DEVICE_HEIGHT * 0.03),
            //                     Row(
            //                       children: <Widget>[
            //                         CustomText(
            //                           text: 'date'.tr,
            //                           type: CustomTextType.title,
            //                           fontSize: 16,
            //                           color: const Color(
            //                             AppColors.colorLineAndText,
            //                           ),
            //                         ),
            //                         SizedBox(width: DEVICE_WIDTH * 0.05),
            //                         Container(
            //                           width: DEVICE_WIDTH * 0.54,
            //                           height: DEVICE_HEIGHT * 0.06,
            //                           decoration: BoxDecoration(
            //                             borderRadius: BorderRadius.circular(
            //                               10,
            //                             ),
            //                             border: Border.all(
            //                               color: const Color(
            //                                 AppColors.colorEndChat,
            //                               ),
            //                             ),
            //                           ),
            //                           child: Center(
            //                             child: TextField(
            //                               controller: controller
            //                                   .dateControllerUpdate[index],
            //                               readOnly: !controller.isEditing,
            //                               keyboardAppearance:
            //                                   Brightness.light,
            //                               keyboardType: TextInputType.text,
            //                               decoration: InputDecoration(
            //                                 contentPadding:
            //                                     EdgeInsets.symmetric(
            //                                       horizontal:
            //                                           DEVICE_WIDTH * 0.04,
            //                                       vertical:
            //                                           DEVICE_HEIGHT * 0.006,
            //                                     ),
            //                                 suffixIcon: SizedBox(
            //                                   width: DEVICE_WIDTH * 0.1,
            //                                   child: Center(
            //                                     child: SvgPicture.asset(
            //                                       iconDate,
            //                                       width: DEVICE_WIDTH * 0.02,
            //                                       height:
            //                                           DEVICE_HEIGHT * 0.02,
            //                                     ),
            //                                   ),
            //                                 ),
            //                                 isCollapsed: true,
            //                                 border: InputBorder.none,
            //                                 hintText: appointment['date'],
            //                                 hintStyle: TextStyle(
            //                                   fontFamily: 'Cairo',
            //                                   fontSize: 14,
            //                                   fontStyle: FontStyle.normal,
            //                                   fontWeight: FontWeight.w400,
            //                                   color: const Color(
            //                                     AppColors.colorHintText,
            //                                   ).withValues(alpha: 20),
            //                                 ),
            //                               ),
            //                             ),
            //                           ),
            //                         ),
            //                       ],
            //                     ),
            //                     SizedBox(height: DEVICE_HEIGHT * 0.03),
            //                     if (controller.showSaveORUpdateBtnList[index])
            //                       Align(
            //                         child: Btn(
            //                           onPressed: () {
            //                             controller.clickSavedAppointment(
            //                               index,
            //                             );
            //                           },
            //                           text: controller.textBtnList[index],
            //                         ),
            //                       )
            //                     else
            //                       Align(
            //                         child: Container(
            //                           decoration: BoxDecoration(
            //                             borderRadius: BorderRadius.circular(
            //                               50,
            //                             ),
            //                             border: Border.all(
            //                               color: const Color(
            //                                 AppColors.colorLineAndText,
            //                               ),
            //                             ),
            //                           ),
            //                           child: Btn(
            //                             onPressed: () {
            //                               controller.updateAppointment(index);
            //                             },
            //                             text: controller.textBtnList[index],
            //                             colorText: const Color(
            //                               AppColors.colorLineAndText,
            //                             ),
            //                             style: ElevatedButton.styleFrom(
            //                               backgroundColor: const Color(
            //                                 AppColors.colorWhiteSelectedType,
            //                               ),
            //                               padding: EdgeInsets.symmetric(
            //                                 vertical: DEVICE_HEIGHT * 0.02,
            //                               ),
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                   ],
            //                 ),
            //               ),
            //             ],
            //           ),
            //         );
            //       },
            //     ),
            //     Align(
            //       child: Btn(onPressed: () {}, text: 'next'.tr),
            //     ),
            //   ],
            // ),
          ],
        ),
      );
    },
  );
}

Widget appointmentsAreRepeated(BuildContext context) {
  return GetBuilder<AppointmentsController>(
    builder: (AppointmentsController controller) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: DEVICE_WIDTH * 0.040),
        child: Column(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CustomText(
                  text: 'day'.tr,
                  type: CustomTextType.title,
                  fontSize: 16,
                  color: const Color(AppColors.colorLineAndText),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.021),
                Container(
                  width: DEVICE_WIDTH * 0.94,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(AppColors.colorWhite),
                      width: 0.8,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    color: const Color(AppColors.colorWhiteSelectedType),
                  ),
                  child: DropdownButton<String>(
                    value: controller.selectedValueRepeated,
                    underline: const SizedBox(),
                    isExpanded: true,
                    padding: EdgeInsets.symmetric(
                      horizontal: DEVICE_WIDTH * 0.03,
                      vertical: DEVICE_HEIGHT * 0.011,
                    ),
                    icon: SvgPicture.asset(iconArrawList),
                    style: const TextStyle(color: Colors.black, fontSize: 16),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        controller.updateSelectedRepeated(newValue);
                      }
                    },
                    items: controller.listDays
                        .map<DropdownMenuItem<String>>(
                          (String value) => DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                  ),
                ),
                if (controller.showDayError)
                  CustomText(
                    text: 'fro_or_to_field'.tr,
                    type: CustomTextType.title,
                    fontSize: 11,
                    color: const Color(AppColors.colorError),
                  ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.015),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomInput(
                      title: 'from'.tr,
                      hint: 'start_seccion'.tr,
                      controller: controller.fromRepeatedController,
                      showValidMessage: controller.showFromRepeatedError,
                      textIsValid: 'fro_or_to_field'.tr,
                      colorLabel: AppColors.colorLineAndText,
                      keyboardType: TextInputType.datetime,
                      bottomSpacing: DEVICE_HEIGHT * 0.0,
                      widthContainer: 0.44,
                      sizespace: DEVICE_HEIGHT * 0.000023,
                    ),
                  ],
                ),
                SizedBox(width: DEVICE_WIDTH * 0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CustomInput(
                      title: 'to'.tr,
                      hint: 'end_seccion'.tr,
                      controller: controller.toRepeatedController,
                      showValidMessage: controller.showToRepeatedError,
                      textIsValid: 'fro_or_to_field'.tr,
                      colorLabel: AppColors.colorLineAndText,
                      keyboardType: TextInputType.datetime,
                      bottomSpacing: DEVICE_HEIGHT * 0.0,
                      sizespace: DEVICE_HEIGHT * 0.000023,
                      widthContainer: 0.44,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.05),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CustomInput(
                  widthContainer: 0.9,
                  title: 'number_of_cases'.tr,
                  hint: 'write_number_of_cases'.tr,
                  controller: controller.numberRepeatedController,
                  showValidMessage: controller.showNumberRepeatedError,
                  textIsValid: 'number_of_cases_field'.tr,
                  colorLabel: AppColors.colorLineAndText,
                  keyboardType: TextInputType.number,
                  bottomSpacing: DEVICE_HEIGHT * 0.0,
                  sizespace: DEVICE_HEIGHT * 0.000023,
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.06),
            Align(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                    color: const Color(AppColors.colorLineAndText),
                  ),
                ),
                child: Btn(
                  size: 14,
                  colorText: const Color(AppColors.colorLineAndText),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      AppColors.colorWhiteSelectedType,
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: DEVICE_HEIGHT * 0.02,
                    ),
                  ),
                  onPressed: () {
                    controller.createAppointmentsRepeated();
                  },
                  isLoading: controller.isLoading,
                  text: 'create'.tr,
                ),
              ),
            ),
            Column(
              children: <Widget>[
                SizedBox(height: DEVICE_HEIGHT * 0.06),
                Container(
                  height: DEVICE_HEIGHT * 0.001,
                  width: DEVICE_WIDTH,
                  color: const Color.fromARGB(78, 128, 128, 31),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.06),
                ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.listAppointment.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: const EdgeInsets.all(20),
                      width: DEVICE_WIDTH * 0.88,
                      margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.034),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(AppColors.colorWhiteSelectedType),
                        boxShadow: <BoxShadow>[
                          const BoxShadow(
                            color: Color.fromARGB(88, 189, 189, 189),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  CustomText(
                                    text: '${(index + 1).toString()}. ',
                                    type: CustomTextType.title,
                                    fontSize: 16,
                                    color: const Color(
                                      AppColors.colorLineAndText,
                                    ),
                                  ),
                                  CustomText(
                                    text:
                                        controller
                                            .listAppointment[index]['day'] ??
                                        '',
                                    type: CustomTextType.title,
                                    fontSize: 16,
                                    color: const Color(
                                      AppColors.colorLineAndText,
                                    ),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: controller.isLoadingDelete
                                    ? null
                                    : () {
                                        controller.deleteAppointment(
                                          controller
                                                  .listAppointment[index]['doctorScheduleId'] ??
                                              0,
                                        );
                                      },
                                child: controller.isLoadingDelete
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : SvgPicture.asset(
                                        iconClose,
                                        width: 12,
                                        height: 12,
                                      ),
                              ),
                            ],
                          ),
                          SizedBox(height: DEVICE_HEIGHT * 0.02),
                          Container(
                            width: DEVICE_WIDTH,
                            margin: EdgeInsets.symmetric(
                              horizontal: DEVICE_WIDTH * 0.04,
                            ),
                            child: Column(
                              children: <Widget>[
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Row(
                                      children: <Widget>[
                                        CustomText(
                                          text: 'from'.tr,
                                          type: CustomTextType.title,
                                          fontSize: 16,
                                          color: const Color(
                                            AppColors.colorLineAndText,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          width: 66,
                                          height: DEVICE_HEIGHT * 0.05,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            border: Border.all(
                                              color: const Color(
                                                AppColors.colorEndChat,
                                              ),
                                            ),
                                          ),
                                          child: Center(
                                            child: TextField(
                                              onChanged: (String value) {
                                                controller
                                                        .listAppointment[index]['startTime'] =
                                                    value;
                                              },
                                              textAlign: TextAlign.center,
                                              keyboardAppearance:
                                                  Brightness.light,
                                              keyboardType:
                                                  TextInputType.datetime,
                                              decoration: InputDecoration(
                                                isCollapsed: true,
                                                border: InputBorder.none,
                                                hintText:
                                                    controller
                                                        .listAppointment[index]['startTime'] ??
                                                    '',
                                                hintStyle: TextStyle(
                                                  fontFamily: 'Cairo',
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.normal,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color(
                                                    AppColors.colorHintText,
                                                  ).withValues(alpha: 20),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: <Widget>[
                                        CustomText(
                                          text: 'to'.tr,
                                          type: CustomTextType.title,
                                          fontSize: 16,
                                          color: const Color(
                                            AppColors.colorLineAndText,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          width: 66,
                                          height: DEVICE_HEIGHT * 0.05,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            border: Border.all(
                                              color: const Color(
                                                AppColors.colorEndChat,
                                              ),
                                            ),
                                          ),
                                          child: Center(
                                            child: TextField(
                                              onChanged: (String value) {
                                                controller
                                                        .listAppointment[index]['endTime'] =
                                                    value;
                                              },
                                              textAlign: TextAlign.center,
                                              keyboardAppearance:
                                                  Brightness.light,
                                              keyboardType:
                                                  TextInputType.datetime,
                                              decoration: InputDecoration(
                                                isCollapsed: true,
                                                border: InputBorder.none,
                                                hintText:
                                                    controller
                                                        .listAppointment[index]['endTime'] ??
                                                    '',
                                                hintStyle: TextStyle(
                                                  fontFamily: 'Cairo',
                                                  fontSize: 14,
                                                  fontStyle: FontStyle.normal,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color(
                                                    AppColors.colorHintText,
                                                  ).withValues(alpha: 20),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.03),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    CustomText(
                                      text: 'number_of_cases'.tr,
                                      type: CustomTextType.title,
                                      fontSize: 16,
                                      color: const Color(
                                        AppColors.colorLineAndText,
                                      ),
                                    ),
                                    Container(
                                      width: 66,
                                      height: DEVICE_HEIGHT * 0.05,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: const Color(
                                            AppColors.colorEndChat,
                                          ),
                                        ),
                                      ),
                                      child: Center(
                                        child: TextField(
                                          onChanged: (String value) {
                                            controller
                                                    .listAppointment[index]['capacity'] =
                                                value;
                                          },
                                          textAlign: TextAlign.center,
                                          keyboardAppearance: Brightness.light,
                                          keyboardType: TextInputType.datetime,
                                          decoration: InputDecoration(
                                            isCollapsed: true,
                                            border: InputBorder.none,
                                            hintText:
                                                (controller.listAppointment[index]['capacity'] ??
                                                        0)
                                                    .toString(),
                                            hintStyle: TextStyle(
                                              fontFamily: 'Cairo',
                                              fontSize: 14,
                                              fontStyle: FontStyle.normal,
                                              fontWeight: FontWeight.w400,
                                              color: const Color(
                                                AppColors.colorHintText,
                                              ).withValues(alpha: 20),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.03),
                                Align(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(
                                        color: const Color(
                                          AppColors.colorLineAndText,
                                        ),
                                      ),
                                    ),
                                    child: Btn(
                                      isLoading: controller.isLoading,
                                      onPressed: () {
                                        // ignore: always_specify_types
                                        final appointment =
                                            controller.listAppointment[index];
                                        controller.updateAppointmentRepeated(
                                          appointment['doctorScheduleId'] ?? 0,
                                          appointment['day'] ?? '',
                                          appointment['startTime'] ?? '',
                                          appointment['endTime'] ?? '',
                                          appointment['capacity'].toString(),
                                        );
                                      },
                                      text: 'update'.tr,
                                      colorText: const Color(
                                        AppColors.colorLineAndText,
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          AppColors.colorWhiteSelectedType,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          vertical: DEVICE_HEIGHT * 0.02,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Align(
                  child: Btn(
                    onPressed: () {
                      Get.toNamed(routeHome);
                    },
                    text: 'next'.tr,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
