import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class Analays extends StatelessWidget {
  const Analays({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AnalaysController>(
      init: AnalaysController(),
      builder: (AnalaysController controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.only(top: DEVICE_HEIGHT * 0.03),
              child: Column(
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      CustomText(
                        text: 'analayses'.tr,
                        fontSize: 18,
                        type: CustomTextType.title,
                        color: const Color(AppColors.colorTextBlue),
                      ),
                      SizedBox(width: DEVICE_WIDTH * 0.02),
                      SvgPicture.asset(
                        iconCard,
                        width: DEVICE_WIDTH * 0.04,
                        height: DEVICE_HEIGHT * 0.03,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.09),
                  // Column(
                  //   // ignore: always_specify_types
                  //   children: List.generate(controller.prescriptions.length, (
                  //     int index,
                  //   ) {
                  //     final AnalaysesItem item = controller.prescriptions[index];
                  //     return Padding(
                  //       padding: const EdgeInsets.only(bottom: 16.0),
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: <Widget>[
                  //           CustomText(
                  //             text: 'name_analayses'.tr,
                  //             fontSize: 16,
                  //             type: CustomTextType.title,
                  //             color: const Color(AppColors.colorLabel),
                  //           ),
                  //           SizedBox(height: DEVICE_HEIGHT * 0.01),
                  //           Container(
                  //             width: DEVICE_WIDTH,
                  //             decoration: BoxDecoration(
                  //               border: Border.all(
                  //                 color: const Color(AppColors.colorWhite),
                  //                 width: 0.8,
                  //               ),
                  //               borderRadius: BorderRadius.circular(10),
                  //               color: const Color(
                  //                 AppColors.colorWhiteSelectedType,
                  //               ),
                  //             ),
                  //             child: DropdownButton<analays>(
                  //               underline: const SizedBox(),
                  //               isExpanded: true,
                  //               padding: EdgeInsets.symmetric(
                  //                 horizontal: DEVICE_HEIGHT * 0.025,
                  //                 vertical: DEVICE_WIDTH * 0.011,
                  //               ),
                  //               value: item.selectedanalays,
                  //               hint: CustomText(
                  //                 text: 'select_analayses'.tr,
                  //                 fontSize: 14,
                  //                 type: CustomTextType.button,
                  //                 color: const Color(AppColors.colorTextBlue),
                  //               ),
                  //               icon: SvgPicture.asset(iconArrawList),
                  //               style: const TextStyle(
                  //                 color: Colors.black,
                  //                 fontSize: 16,
                  //               ),
                  //               onChanged: (analays? newValue) {
                  //                 controller.updateanalays(index, newValue!);
                  //               },
                  //               items: controller.listanalays.map((analays specialty) {
                  //                 return DropdownMenuItem<analays>(
                  //                   value: specialty,
                  //                   child: Text(specialty.name),
                  //                 );
                  //               }).toList(),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     );
                  //   }),
                  // ),
                  SizedBox(height: DEVICE_HEIGHT * 0.05),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        width: 2,
                        color: const Color(AppColors.colorLineAndText),
                      ),
                    ),
                    child: Btn(
                      type: CustomTextType.styleButton,
                      customHeight: 0.07,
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
                        controller.addPrescription();
                      },
                      text: 'create_new_dosage'.tr,
                    ),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.07),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CustomInput(
                        border: Border.all(
                          color: const Color.fromARGB(62, 128, 128, 166),
                        ),
                        title: 'notes'.tr,
                        hint: 'write_notes'.tr,
                        widthContainer: 0.90,
                        controller: controller.notesController,
                        showValidMessage: controller.showNotesError,
                        textIsValid: 'is_valid_name_field'.tr,
                        colorLabel: AppColors.colorLabel,
                        keyboardType: TextInputType.text,
                        bottomSpacing: DEVICE_HEIGHT * 0.0,
                        sizespace: DEVICE_HEIGHT * 0.000023,
                      ),
                    ],
                  ),
                  // if (controller.isFormValid)
                  //   SizedBox(height: DEVICE_HEIGHT * 0.07),
                  // if (controller.isFormValid)
                  //   Container(
                  //     width: DEVICE_WIDTH * 0.90,
                  //     decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(50),
                  //       border: Border.all(
                  //         width: 2,
                  //         color: const Color(AppColors.colorLineAndText),
                  //       ),
                  //     ),
                  //     child: Btn(
                  //       type: CustomTextType.styleButton,
                  //       customWidth: 0.44,
                  //       customHeight: 0.07,
                  //       size: 14,
                  //       colorText: const Color(AppColors.colorLineAndText),
                  //       style: ElevatedButton.styleFrom(
                  //         backgroundColor: const Color(
                  //           AppColors.colorWhiteSelectedType,
                  //         ),
                  //         padding: EdgeInsets.symmetric(
                  //           vertical: DEVICE_HEIGHT * 0.02,
                  //         ),
                  //       ),
                  //       onPressed: () {},
                  //       text: 'skep'.tr,
                  //     ),
                  //   ),
                  SizedBox(height: DEVICE_HEIGHT * 0.08),
                  Row(
                    children: <Widget>[
                      if (controller.isFormValidSkipe)
                        Container(
                          width: DEVICE_WIDTH * 0.44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                              width: 2,
                              color: const Color(AppColors.colorLineAndText),
                            ),
                          ),
                          child: Btn(
                            type: CustomTextType.styleButton,
                            customWidth: 0.44,
                            customHeight: 0.07,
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
                            onPressed: () {},
                            text: 'skep'.tr,
                          ),
                        ),
                      SizedBox(width: DEVICE_WIDTH * 0.027),
                      Btn(
                        type: CustomTextType.styleButton,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.isFormValid
                              ? const Color(AppColors.colorLineAndText)
                              : const Color.fromARGB(94, 0, 123, 189),
                          padding: EdgeInsets.symmetric(
                            vertical: DEVICE_HEIGHT * 0.002,
                          ),
                        ),
                        customWidth: controller.isFormValidSkipe ? 0.44 : 0.88,
                        customHeight: controller.isFormValidSkipe ? 0.07 : 0.08,
                        size: 12,
                        onPressed: () =>
                                controller.saveAnalsyes(),
                        // onPressed: controller.isFormValid
                        //     ? () {
                        //         controller.saveAnalsyes();
                        //       }
                        //     : null,
                        text: controller.textBtnSaveOrNext,
                      ),
                    ],
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.05),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
