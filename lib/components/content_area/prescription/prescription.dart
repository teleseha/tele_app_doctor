import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class Prescription extends StatelessWidget {
  Prescription({super.key});

  final ChangeParamContentAndNextPage change = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PrescriptionController>(
      init: PrescriptionController(),
      builder: (PrescriptionController controller) {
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
                        text: 'prescription'.tr,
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
                  Column(
                    // ignore: always_specify_types
                    children: List.generate(controller.prescriptions.length, (
                      int index,
                    ) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CustomText(
                              text: 'medicine'.tr,
                              fontSize: 16,
                              type: CustomTextType.title,
                              color: const Color(AppColors.colorLabel),
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.01),
                            Container(
                              width: DEVICE_WIDTH,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(AppColors.colorWhite),
                                  width: 0.8,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: const Color(
                                  AppColors.colorWhiteSelectedType,
                                ),
                              ),
                              child: DropdownButton<Drug>(
                                underline: const SizedBox(),
                                isExpanded: true,
                                padding: EdgeInsets.symmetric(
                                  horizontal: DEVICE_HEIGHT * 0.025,
                                  vertical: DEVICE_WIDTH * 0.011,
                                ),
                                value: controller.selectedDrug,
                                hint: CustomText(
                                  text: 'enter_medicine'.tr,
                                  fontSize: 14,
                                  type: CustomTextType.button,
                                  color: const Color(AppColors.colorTextBlue),
                                ),
                                icon: SvgPicture.asset(iconArrawList),
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                                onChanged: (Drug? newValue) {
                                  // controller.updateDrug(index, newValue!);
                                },
                                items: controller.listDrugs.map((Drug drug) {
                                  return DropdownMenuItem<Drug>(
                                    value: drug,
                                    child: Text(drug.name),
                                  );
                                }).toList(),
                              ),
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.02),
                            CustomInput(
                              border: Border.all(
                                color: const Color.fromARGB(62, 128, 128, 166),
                              ),
                              title: 'dosage'.tr,
                              hint: 'write_dosage'.tr,
                              widthContainer: 0.90,
                              controller: controller.dosageController,
                              showValidMessage: controller.showDosageController,
                              colorLabel: AppColors.colorLabel,
                              keyboardType: TextInputType.text,
                              bottomSpacing: DEVICE_HEIGHT * 0.0,
                              sizespace: DEVICE_HEIGHT * 0.000023,
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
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
                        // controller.addPrescription();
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
                  // Container(
                  //   width: DEVICE_WIDTH * 0.90,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(50),
                  //     border: Border.all(
                  //       width: 2,
                  //       color: const Color(AppColors.colorLineAndText),
                  //     ),
                  //   ),
                  //   child: Btn(
                  //     type: CustomTextType.styleButton,
                  //     customWidth: 0.44,
                  //     customHeight: 0.07,
                  //     size: 14,
                  //     colorText: const Color(AppColors.colorLineAndText),
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: const Color(
                  //         AppColors.colorWhiteSelectedType,
                  //       ),
                  //       padding: EdgeInsets.symmetric(
                  //         vertical: DEVICE_HEIGHT * 0.02,
                  //       ),
                  //     ),
                  //     onPressed: () {},
                  //     text: 'skep'.tr,
                  //   ),
                  // ),
                  SizedBox(height: DEVICE_HEIGHT * 0.08),
                  Row(
                    children: <Widget>[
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
                          onPressed: () {
                            change.changeComponent('rays');
                          },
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
                        customWidth: 0.44,
                        customHeight: 0.07,
                        size: 12,
                        onPressed: () => controller.savePrescriptions(),
                        // onPressed: controller.isFormValid
                        //     ? () {
                        //         controller.savePrescriptions();
                        //       }
                        //     : null,
                        text: controller.textBtnSaveOrNext,
                        isLoading: controller.isLoading,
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
