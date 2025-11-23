import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class Login extends StatelessWidget {
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (LoginController controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                SizedBox(height: DEVICE_HEIGHT * 0.1),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: SvgPicture.asset(
                    iconLogoLogin,
                    width: 142,
                    height: 44,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.12),
                Container(
                  margin: EdgeInsets.symmetric(
                    vertical: DEVICE_HEIGHT * 0.035,
                    horizontal: DEVICE_HEIGHT * 0.03,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        SizedBox(height: DEVICE_HEIGHT * 0.014),
                        CustomText(
                          text: 'login'.tr,
                          fontSize: 24,
                          type: CustomTextType.title,
                          color: const Color(AppColors.colorTextBlue),
                        ),
                        Column(
                          children: <Widget>[
                            SizedBox(height: DEVICE_HEIGHT * 0.053),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                CustomInput(
                                  radius: 20,
                                  border: Border.all(
                                    color: const Color.fromRGBO(
                                      218,
                                      218,
                                      218,
                                      1,
                                    ),
                                  ),
                                  title: 'number_phone'.tr,
                                  hint: 'number_phone_field'.tr,
                                  inputType: CustomInputType.mobile ,
                                  onDialCodeChange: (String a)=>controller.dialCode=a,
                                  onPhoneNumberChange: (String a)=>controller.purePhoneNumber=a,
                                  controller: controller.phoneNumberController,
                                  showValidMessage:
                                      controller.showPhoneNumberError,
                                  textIsValid: controller.phoneErrorMessage,
                                  colorLabel: AppColors.colorLineAndText,
                                  keyboardType: TextInputType.phone,
                                  bottomSpacing: DEVICE_HEIGHT * 0.0,
                                  sizespace: DEVICE_HEIGHT * 0.000023,
                                  suffixIconPath: iconNumber,
                                ),
                              ],
                            ),
                            SizedBox(height: DEVICE_HEIGHT * 0.046),
                            Btn(
                              text: 'next'.tr,
                              onPressed: controller.handleLogin,
                              isLoading: controller.isLoading,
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
        );
      },
    );
  }
}
