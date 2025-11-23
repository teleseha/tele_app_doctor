import 'package:flutter_svg/svg.dart';

import '../../../../general_exports.dart';

class StepOne extends StatelessWidget {
  const StepOne({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StartStepsController>(
      builder: (StartStepsController controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(
                vertical: DEVICE_HEIGHT * 0.075,
                horizontal: DEVICE_WIDTH * 0.03,
              ),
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
                  SizedBox(height: DEVICE_HEIGHT * 0.07),
                  Container(
                    width: DEVICE_WIDTH,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        GestureDetector(
                          onTap: () {
                            controller.pickImage();
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              CustomText(
                                text: 'create_small_image'.tr,
                                type: CustomTextType.title,
                                fontSize: 14,
                                color: const Color(AppColors.colorLineAndText),
                              ),
                              SizedBox(height: DEVICE_HEIGHT * 0.018),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: DEVICE_WIDTH * 0.03,
                                  vertical: DEVICE_HEIGHT * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: const Color(
                                    AppColors.colorWhiteSelectedType,
                                  ),
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.1,
                                      ),
                                      spreadRadius: 1,
                                      blurRadius: 5,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    SvgPicture.asset(
                                      iconUplodProfile,
                                      width: DEVICE_WIDTH * 0.09,
                                      height: DEVICE_HEIGHT * 0.09,
                                    ),
                                    CustomText(
                                      text:
                                          controller.selectedDoctorImage == null
                                          ? 'upload_small_image'.tr
                                          : 'image_uploaded_successfully'.tr,
                                      type: CustomTextType.title,
                                      fontSize: 12,
                                      color: const Color(
                                        AppColors.colorLineAndText,
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      iconUpload,
                                      width: DEVICE_WIDTH * 0.1,
                                      height: DEVICE_HEIGHT * 0.04,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.035),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CustomInput(
                              title: 'name'.tr,
                              hint: 'name_field'.tr,
                              controller: controller.nameController,
                              showValidMessage: controller.showNameError1,
                              textIsValid: 'is_valid_name_field'.tr,
                              colorLabel: AppColors.colorLineAndText,
                              keyboardType: TextInputType.text,
                              bottomSpacing: DEVICE_HEIGHT * 0.0,
                              sizespace: DEVICE_HEIGHT * 0.000023,
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.035),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CustomText(
                              text: 'academic_degree'.tr,
                              fontSize: 16,
                              type: CustomTextType.title,
                              color: const Color(AppColors.colorLineAndText),
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.019),
                            Wrap(
                              spacing: 11,
                              runSpacing: 11,
                              // ignore: always_specify_types
                              children: List.generate(
                                controller.academicDegreeKeys.length,
                                (int index) {
                                  final String key =
                                      controller.academicDegreeKeys[index];
                                  final bool isSelected =
                                      controller.selectedAcademicDegree == key;
                                  return GestureDetector(
                                    onTap: () {
                                      controller.selectedAcademicDegree = key;
                                      controller.update();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: DEVICE_WIDTH * 0.39,
                                      height: DEVICE_HEIGHT * 0.054,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(
                                                AppColors.colorLineAndText,
                                              )
                                            : const Color.fromARGB(
                                                133,
                                                195,
                                                218,
                                                235,
                                              ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: CustomText(
                                        text: key.tr, // الترجمة هنا فقط
                                        type: CustomTextType.title,
                                        fontSize: 12,
                                        color: isSelected
                                            ? const Color(
                                                AppColors
                                                    .colorWhiteSelectedType,
                                              )
                                            : const Color(
                                                AppColors.colorLineAndText,
                                              ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.035),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CustomText(
                              text: 'specialties'.tr,
                              fontSize: 16,
                              type: CustomTextType.title,
                              color: const Color(AppColors.colorLineAndText),
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.019),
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
                              child: DropdownButton<String>(
                                underline: const SizedBox(),
                                isExpanded: true,
                                padding: EdgeInsets.symmetric(
                                  horizontal: DEVICE_HEIGHT * 0.024,
                                  vertical: DEVICE_WIDTH * 0.011,
                                ),
                                value: controller.selectedSpeciality,
                                icon: SvgPicture.asset(iconArrawList),
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    controller.selectedSpeciality = newValue;
                                    controller.update();
                                  }
                                },
                                items: controller.listSpecialties
                                    .map<DropdownMenuItem<String>>(
                                      (String value) =>
                                          DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          ),
                                    )
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.035),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CustomInput(
                              title: 'public_specialties'.tr,
                              hint: 'public_specialties_field'.tr,
                              controller: controller.publicSpecialties,
                              showValidMessage:
                                  controller.showPublicSpecialtiesErrorNumber,
                              textIsValid:
                                  'is_valid_public_specialties_field'.tr,
                              colorLabel: AppColors.colorLineAndText,
                              keyboardType: TextInputType.text,
                              bottomSpacing: DEVICE_HEIGHT * 0.0,
                              sizespace: DEVICE_HEIGHT * 0.000023,
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.035),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                CustomInput(
                                  widthContainer: 0.4,
                                  title: 'consultation_fee'.tr,
                                  hint: 'consultation_fee_field'.tr,
                                  controller: controller.consultationFee,
                                  showValidMessage:
                                      controller.showconsultationFeeError,
                                  textIsValid:
                                      'is_valid_consultation_fee_field'.tr,
                                  colorLabel: AppColors.colorLineAndText,
                                  keyboardType: TextInputType.number,
                                  bottomSpacing: DEVICE_HEIGHT * 0.0,
                                  sizespace: DEVICE_HEIGHT * 0.000023,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                CustomInput(
                                  widthContainer: 0.4,
                                  title: 'consultation_fee_1'.tr,
                                  hint: 'consultation_fee_field_1'.tr,
                                  controller: controller.consultationFee1,
                                  showValidMessage:
                                      controller.showconsultationFeeError1,
                                  textIsValid:
                                      'is_valid_consultation_fee_field_1'.tr,
                                  colorLabel: AppColors.colorLineAndText,
                                  keyboardType: TextInputType.number,
                                  bottomSpacing: DEVICE_HEIGHT * 0.0,
                                  sizespace: DEVICE_HEIGHT * 0.000023,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.065),
                        Column(
                          children: <Widget>[
                            Column(
                              children: <Widget>[
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: StepIndicator(
                                    currentStep: controller.currentStep,
                                    totalSteps: controller.numberOfStep,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.04),
                            Btn(
                              onPressed: () {
                                final StartStepsController controllerSteps =
                                    Get.find();
                                controllerSteps.onNextButtonPress();
                              },
                              text: 'next'.tr,
                              isLoading: controller.isLoading,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
