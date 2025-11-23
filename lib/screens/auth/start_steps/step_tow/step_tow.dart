import 'package:flutter_svg/svg.dart';

import '../../../../general_exports.dart';

class StepTow extends StatelessWidget {
  const StepTow({super.key});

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
                  SizedBox(height: DEVICE_HEIGHT * 0.05),
                  Column(
                    children: <Widget>[
                      GestureDetector(
                        onTap: () {
                          controller.pickImage();
                        },
                        child: controller.selectedDoctorImage == null
                            ? SvgPicture.asset(
                                iconUplodProfile,
                                width: DEVICE_WIDTH * 0.2,
                                height: DEVICE_HEIGHT * 0.2,
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.file(
                                  controller.selectedDoctorImage!,
                                  width: DEVICE_WIDTH * 0.2,
                                  height: DEVICE_HEIGHT * 0.2,
                                ),
                              ),
                      ),
                      SizedBox(height: DEVICE_HEIGHT * 0.012),
                      CustomText(
                        text: 'create_image'.tr,
                        type: CustomTextType.title,
                        fontSize: 14,
                        color: const Color(AppColors.colorLineAndText),
                      ),
                    ],
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.045),
                  Container(
                    alignment: Alignment.topRight,
                    child: CustomText(
                      text: 'tell_us'.tr,
                      type: CustomTextType.title,
                      fontSize: 20,
                      color: const Color(AppColors.colorTextBlue),
                    ),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.025),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CustomInput(
                        maxLines: 3,
                        title: 'brief_about_you'.tr,
                        hint: 'brief_about_you_field'.tr,
                        controller: controller.briefAboutYouController,
                        showValidMessage: controller.showbriefAboutYouError,
                        textIsValid: 'is_valid_brief_about_you_field'.tr,
                        colorLabel: AppColors.colorLineAndText,
                        keyboardType: TextInputType.text,
                        bottomSpacing: DEVICE_HEIGHT * 0.0,
                        sizespace: DEVICE_HEIGHT * 0.000023,
                      ),
                    ],
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.035),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.only(top: 1, right: 18),
                        child: CustomInput(
                          onTap: () {
                            controller.pickDate(context);
                          },
                          border: Border.all(
                            color: const Color(
                              AppColors.colorWhiteSelectedType,
                            ),
                          ),
                          readOnly: true,
                          title: 'date_age'.tr,
                          hint: '08/27',
                          controller: controller.dateController,
                          showValidMessage:
                              controller.showdateStepThreeControllerError,
                          textIsValid: 'is_valid_enter_age'.tr,
                          widthContainer: 0.32,
                          sizespace: 0.019,
                          colorLabel: AppColors.colorLineAndText,
                          keyboardType: TextInputType.text,
                          suffixIconPath: iconDate,
                        ),
                      ),
                      SizedBox(width: DEVICE_WIDTH * 0.04),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          CustomText(
                            text: 'type'.tr,
                            type: CustomTextType.title,
                            fontSize: 16,
                            color: const Color(AppColors.colorLineAndText),
                          ),
                          SizedBox(height: DEVICE_HEIGHT * 0.019),
                          Row(
                            // ignore: always_specify_types
                            children: controller.typeGenerate.map<Widget>((
                              item,
                            ) {
                              return Row(
                                children: <Widget>[
                                  GestureDetector(
                                    onTap: () {
                                      controller.changeTypeGenerate(
                                        item[code]!,
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            controller.selectedMaleCode ==
                                                item[code]
                                            ? const Color(
                                                AppColors.colorLineAndText,
                                              )
                                            : const Color(
                                                AppColors
                                                    .colorWhiteSelectedType,
                                              ),
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: <BoxShadow>[
                                          const BoxShadow(
                                            color: Color.fromARGB(
                                              88,
                                              189,
                                              189,
                                              189,
                                            ),
                                            blurRadius: 5,
                                          ),
                                        ],
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: DEVICE_WIDTH * 0.028,
                                        vertical: DEVICE_HEIGHT * 0.021,
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          CustomText(
                                            text: item[gender] ?? '',
                                            type: CustomTextType.title,
                                            // fontWeight: FontWeight.w400,
                                            fontSize: 16,
                                            color:
                                                controller.selectedMaleCode ==
                                                    item[code]
                                                ? const Color(
                                                    AppColors
                                                        .colorWhiteSelectedType,
                                                  )
                                                : const Color(
                                                    AppColors
                                                        .colorSelectDropDown,
                                                  ),
                                          ),
                                          SizedBox(width: DEVICE_WIDTH * 0.04),
                                          SvgPicture.asset(
                                            item[icon] ?? '',
                                            // ignore: deprecated_member_use
                                            color:
                                                controller.selectedMaleCode ==
                                                    item[code]
                                                ? const Color(
                                                    AppColors
                                                        .colorWhiteSelectedType,
                                                  )
                                                : const Color(
                                                    AppColors
                                                        .colorSelectDropDown,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: DEVICE_WIDTH * 0.04),
                                ],
                              );
                            }).toList(),
                          ),
                          SizedBox(height: DEVICE_HEIGHT * 0.02),
                          IsValid(isValidText: ''.tr),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CustomInput(
                        title: 'address'.tr,
                        hint: 'address_field'.tr,
                        controller: controller.addressController,
                        showValidMessage: controller.showAddressError,
                        textIsValid: 'is_valid_address_field'.tr,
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
                      CustomInput(
                        title: 'university'.tr,
                        hint: 'university_field'.tr,
                        controller: controller.universityController,
                        showValidMessage: controller.showUniversityError,
                        textIsValid: 'is_valid_university_field'.tr,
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
                      CustomInput(
                        title: 'qualifications'.tr,
                        hint: 'qualifications_faild'.tr,
                        controller: controller.qualifications,
                        showValidMessage: controller.showQualificationsError,
                        textIsValid: 'qualifications_faild'.tr,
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
                      CustomInput(
                        maxLines: 3,
                        title: 'practical_experience'.tr,
                        hint: 'practical_experience_field'.tr,
                        controller: controller.practicalExperienceController,
                        showValidMessage:
                            controller.showpracticalExperienceError,
                        textIsValid: 'is_valid_practical_experience_field'.tr,
                        colorLabel: AppColors.colorLineAndText,
                        keyboardType: TextInputType.text,
                        bottomSpacing: DEVICE_HEIGHT * 0.0,
                        sizespace: DEVICE_HEIGHT * 0.000023,
                      ),
                    ],
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.035),
                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: <Widget>[
                  //     CustomInput(
                  //       maxLines: 3,
                  //       title: 'clinical_experience'.tr,
                  //       hint: 'clinical_experience_field'.tr,
                  //       controller: controller.clinicalExperienceController,
                  //       showValidMessage:
                  //           controller.showclinicalExperienceControllerError,
                  //       textIsValid: 'clinical_experience_experience_field'.tr,
                  //       colorLabel: AppColors.colorLineAndText,
                  //       keyboardType: TextInputType.text,
                  //       bottomSpacing: DEVICE_HEIGHT * 0.0,
                  //       sizespace: DEVICE_HEIGHT * 0.000023,
                  //     ),
                  //   ],
                  // ),
                  SizedBox(height: DEVICE_HEIGHT * 0.035),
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
          ),
        );
      },
    );
  }
}
