import 'package:flutter_svg/svg.dart';

import '../../../general_exports.dart';

class Reception extends StatelessWidget {
  Reception({super.key});
  final BottomNavController homeBottom = Get.find();

  @override
  Widget build(BuildContext context) {
    final ChangeParamContentAndNextPage change = Get.find();
    return GetBuilder<ReceptionContentController>(
      init: ReceptionContentController(),
      builder: (ReceptionContentController controller) {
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
                  CustomText(
                    text: 'reception'.tr,
                    fontSize: 18,
                    type: CustomTextType.title,
                    color: const Color(AppColors.colorLineAndText),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.04),
                  SizedBox(
                    height: DEVICE_HEIGHT * 0.52,
                    child: ListView.builder(
                      itemCount: controller.reception.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.04),
                          padding: EdgeInsets.symmetric(
                            horizontal: DEVICE_WIDTH * 0.05,
                            vertical: DEVICE_HEIGHT * 0.025,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(AppColors.colorLastReception),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              CustomText(
                                textAlign: TextAlign.end,
                                text: controller.reception[index]['title'],
                                fontSize: 12,
                                type: CustomTextType.title,
                                color: const Color(AppColors.colorTextBlue),
                              ),
                              SizedBox(height: DEVICE_HEIGHT * 0.01),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Image.asset(
                                        controller.reception[index]['image'],
                                        width: 63,
                                        height: 74,
                                      ),
                                      SizedBox(width: DEVICE_WIDTH * 0.013),
                                      Container(
                                        margin: const EdgeInsets.only(top: 3),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.baseline,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: <Widget>[
                                                CustomText(
                                                  text: controller
                                                      .reception[index]['userName'],
                                                  fontSize: 12,
                                                  type: CustomTextType.title,
                                                  color: const Color(
                                                    AppColors.colorLineAndText,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: DEVICE_WIDTH * 0.01,
                                                ),
                                                SvgPicture.asset(
                                                  iconOneUser,
                                                  width: 14,
                                                  height: 14,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: DEVICE_HEIGHT * 0.01,
                                            ),
                                            CustomText(
                                              text: controller
                                                  .reception[index]['age'],
                                              fontSize: 12,
                                              type: CustomTextType.title,
                                              color: const Color(
                                                AppColors.colorLineAndText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Btn(
                                    size: 14,
                                    customWidth: 0.25,
                                    onPressed: () {
                                      change.selectedReception.value =
                                          controller.reception[index];
                                      change.changeComponent('symptoms');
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
                                    text: 'details'.tr,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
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
