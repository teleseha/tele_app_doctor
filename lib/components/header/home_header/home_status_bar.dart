import 'package:flutter_svg/flutter_svg.dart';

import '../../../general_exports.dart';

class HomeStatusBar extends StatelessWidget {
  HomeStatusBar({super.key});
  final ChangeParamContentAndNextPage change = Get.find();
  final BottomNavController homeBottom = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageContentController>(
      builder: (HomePageContentController controller) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: DEVICE_WIDTH * 0.035),
          child: Container(
            margin: EdgeInsets.only(top: DEVICE_HEIGHT * 0.06),
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Container(
                      margin: EdgeInsets.only(bottom: DEVICE_HEIGHT * 0.02),
                      child: const LogoHome(),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: <Widget>[
                        GestureDetector(
                          onTap: () {
                            // Get.toNamed(routeNotifications);
                          },
                          child: SvgPicture.asset(
                            iconNotification,
                            width: 30,
                            height: 30,
                          ),
                        ),
                        SizedBox(
                          width: DEVICE_WIDTH * 0.04,
                          height: DEVICE_HEIGHT * 0.02,
                          child: Positioned(
                            top: DEVICE_WIDTH * -0.025,
                            right: DEVICE_HEIGHT * -0.002,
                            child: Container(
                              width: DEVICE_WIDTH * 0.03,
                              height: DEVICE_HEIGHT * 0.03,
                              decoration: BoxDecoration(
                                color: const Color(
                                  AppColors.colorPointerNotification,
                                ),
                                shape: BoxShape.circle,
                                border: BoxBorder.all(
                                  color: const Color(
                                    AppColors.colorPointerborder,
                                  ),
                                  width: DEVICE_WIDTH * 0.004,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: DEVICE_HEIGHT * 0.015),
                Align(
                  alignment: Alignment.topRight,
                  child: CustomText(
                    text:
                        '${'doc'.tr} ${controller.nameUserData} ${'say_welcome'.tr}!',
                    fontSize: 20,
                    type: CustomTextType.title,
                    color: const Color(AppColors.colorWhiteSelectedType),
                  ),
                ),
                // SizedBox(height: DEVICE_HEIGHT * 0.027),
                // Container(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: DEVICE_WIDTH * 0.05,
                //     vertical: DEVICE_HEIGHT * 0.025,
                //   ),
                //   decoration: BoxDecoration(
                //     color: const Color(AppColors.colorReception),
                //     borderRadius: BorderRadius.circular(DEVICE_HEIGHT * 0.03),
                //     boxShadow: <BoxShadow>[
                //       BoxShadow(
                //         color: const Color(0xFFDADADA).withValues(alpha: 0.5),
                //         offset: const Offset(0, 2),
                //         blurRadius: 6,
                //       ),
                //     ],
                //   ),
                //   child: controller.checkReservations
                //       ? Row(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: <Widget>[
                //             Column(
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: <Widget>[
                //                 Container(
                //                   margin: const EdgeInsets.only(top: 1),
                //                   child: CustomText(
                //                     text: 'reception'.tr,
                //                     fontSize: 14,
                //                     type: CustomTextType.title,
                //                     color: const Color(AppColors.colorTextBlue),
                //                   ),
                //                 ),
                //                 SizedBox(height: DEVICE_HEIGHT * 0.01),
                //                 Column(
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: <Widget>[
                //                     CustomText(
                //                       text: 'start_your_day'.tr,
                //                       fontSize: 12,
                //                       type: CustomTextType.title,
                //                       color: const Color(
                //                         AppColors.colorLineAndText,
                //                       ),
                //                     ),
                //                     SizedBox(height: DEVICE_HEIGHT * 0.005),
                //                     CustomText(
                //                       text: 'number_of_reception_cases'.tr,
                //                       fontSize: 10,
                //                       type: CustomTextType.title,
                //                       color: const Color(
                //                         AppColors.colorLineAndText,
                //                       ),
                //                     ),
                //                   ],
                //                 ),
                //               ],
                //             ),
                //             Column(
                //               crossAxisAlignment: CrossAxisAlignment.end,
                //               children: <Widget>[
                //                 Container(
                //                   margin: const EdgeInsets.only(left: 5),
                //                   child: SvgPicture.asset(
                //                     iconUsers,
                //                     width: 37,
                //                     height: 26,
                //                   ),
                //                 ),
                //                 const SizedBox(height: 15),
                //                 Btn(
                //                   size: 14,
                //                   customWidth: 0.27,
                //                   onPressed: () {
                //                     change.changeComponent('reception');
                //                     homeBottom.selectedIndexBottomNav.value = 1;
                //                     homeBottom.update();
                //                   },
                //                   style: ElevatedButton.styleFrom(
                //                     backgroundColor: const Color.fromRGBO(
                //                       0,
                //                       123,
                //                       189,
                //                       0.76,
                //                     ),
                //                     padding: EdgeInsets.symmetric(
                //                       vertical: DEVICE_HEIGHT * 0.02,
                //                     ),
                //                   ),
                //                   text: 'going'.tr,
                //                 ),
                //               ],
                //             ),
                //           ],
                //         )
                //       : const SizedBox(),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
