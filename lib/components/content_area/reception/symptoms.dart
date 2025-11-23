import '../../../general_exports.dart';

class Symptoms extends StatelessWidget {
  const Symptoms({super.key});

  @override
  Widget build(BuildContext context) {
    final ChangeParamContentAndNextPage change =
        Get.find<ChangeParamContentAndNextPage>();
    // ignore: invalid_use_of_protected_member, always_specify_types
    final Map data = change.selectedReception.value;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  margin: EdgeInsets.only(
                    top: DEVICE_HEIGHT * 0.03,
                    right: DEVICE_WIDTH * 0.03,
                    left: DEVICE_WIDTH * 0.03,
                  ),
                  child: CustomText(
                    text: 'symptoms'.tr,
                    fontSize: 16,
                    type: CustomTextType.title,
                    color: const Color(AppColors.colorTextBlue),
                  ),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.025),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: DEVICE_WIDTH * 0.06),
                  child: Column(
                    // ignore: always_specify_types
                    children: List.generate(data['symptoms'].length, (
                      int index,
                    ) {
                      final String symptom = data['symptoms'][index];
                      return Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                width: DEVICE_WIDTH * 0.01,
                                height: DEVICE_HEIGHT * 0.005,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(width: DEVICE_WIDTH * 0.02),
                              CustomText(
                                text: symptom,
                                fontSize: 14,
                                type: CustomTextType.button,
                                color: const Color(
                                  AppColors.colorSelectDropDown,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: DEVICE_HEIGHT * 0.025),
                        ],
                      );
                    }),
                  ),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.001),
                Container(
                  margin: EdgeInsets.only(
                    top: DEVICE_HEIGHT * 0.03,
                    right: DEVICE_WIDTH * 0.03,
                    left: DEVICE_WIDTH * 0.03,
                  ),
                  child: CustomText(
                    text: 'medical_history'.tr,
                    fontSize: 16,
                    type: CustomTextType.title,
                    color: const Color(AppColors.colorTextBlue),
                  ),
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.025),
                Column(
                  // ignore: always_specify_types
                  children: List.generate(data['medicalHistory'].length, (
                    int index,
                  ) {
                    final Map<String, dynamic> medicalHistory =
                        data['medicalHistory'][index];
                    final String title = medicalHistory['title'] as String;
                    final List<Map<String, String>> items =
                        medicalHistory['items'] as List<Map<String, String>>;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        CustomText(
                          text: title,
                          fontSize: 14,
                          type: CustomTextType.title,
                          color: const Color(AppColors.colorLineAndText),
                        ),
                        SizedBox(height: DEVICE_HEIGHT * 0.015),
                        Column(
                          // ignore: always_specify_types
                          children: List.generate(items.length, (int i) {
                            final Map<String, String> item = items[i];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: DEVICE_WIDTH * 0.05,
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      CustomText(
                                        text: '${i + 1}. ',
                                        fontSize: 16,
                                        type: CustomTextType.button,
                                        color: const Color(
                                          AppColors.colorSelectDropDown,
                                        ),
                                      ),
                                      CustomText(
                                        text: item['name']!,
                                        fontSize: 16,
                                        type: CustomTextType.button,
                                        color: const Color(
                                          AppColors.colorSelectDropDown,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.015),
                                Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: DEVICE_WIDTH * 0.09,
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      Container(
                                        width: DEVICE_WIDTH * 0.01,
                                        height: DEVICE_HEIGHT * 0.005,
                                        decoration: const BoxDecoration(
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(width: DEVICE_WIDTH * 0.02),
                                      CustomText(
                                        text: item['details']!,
                                        fontSize: 12,
                                        type: CustomTextType.button,
                                        color: const Color(
                                          AppColors.colorSelectDropDown,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: DEVICE_HEIGHT * 0.025),
                              ],
                            );
                          }),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.1),
            Btn(
              customWidth: 0.75,
              onPressed: () {
                change.changeComponent('specialization');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(0, 123, 189, 0.76),
                padding: EdgeInsets.symmetric(vertical: DEVICE_HEIGHT * 0.02),
              ),
              text: 'determining_specialization'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
