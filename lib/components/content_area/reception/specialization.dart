
import '../../../general_exports.dart';

class Specialization extends StatelessWidget {
  Specialization({super.key});
  final BottomNavController bottomController = Get.put(BottomNavController());
  final ChangeParamContentAndNextPage change = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageContentController>(
      builder: (HomePageContentController controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(
                top: DEVICE_HEIGHT * 0.01,
                left: DEVICE_WIDTH * 0.01,
              ),
              child: CustomText(
                text: 'specialties'.tr,
                fontSize: 16,
                type: CustomTextType.title,
                color: const Color(AppColors.colorSpecialties),
              ),
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.022),
            const Expanded(
              child: SingleChildScrollView(
                child: Align(
                  // child: Wrap(
                  //   spacing: controller.checkReservations
                  //       ? DEVICE_HEIGHT * 0.005
                  //       : 1,
                  //   runSpacing: DEVICE_HEIGHT * 0.018,
                  //   children: <Widget>[
                  //     ...controller.specialtiesWithSub.asMap().map((
                  //       int index,
                  //       Map<String, dynamic> e,
                  //     ) {
                  //       // ignore: always_specify_types
                  //       return MapEntry(
                  //         index,
                  //         GestureDetector(
                  //           onTap: () {
                  //             controller.selectedSpecialtyIndex = index;
                  //             controller.update();
                  //           },
                  //           child: Card(
                  //             elevation:
                  //                 controller.selectedSpecialtyIndex == index
                  //                 ? 4
                  //                 : 1,
                  //             child: Container(
                  //               // width: DEVICE_WIDTH * 0.15,
                  //               width: DEVICE_WIDTH * 0.252,
                  //               height: DEVICE_HEIGHT * 0.147,
                  //               // height: DEVICE_HEIGHT * 0.108,
                  //               margin: const EdgeInsets.all(2),
                  //               decoration: BoxDecoration(
                  //                 color:
                  //                     controller.selectedSpecialtyIndex == index
                  //                     // ignore: deprecated_member_use
                  //                     ? Colors.blue.withOpacity(0.2)
                  //                     : const Color(
                  //                         AppColors.colorWhiteSelectedType,
                  //                       ),
                  //                 borderRadius: BorderRadius.circular(10),
                  //               ),
                  //               child: Column(
                  //                 mainAxisAlignment: MainAxisAlignment.center,
                  //                 children: <Widget>[
                  //                   SvgPicture.asset(
                  //                     e['icon'],
                  //                     width: DEVICE_WIDTH * 0.05,
                  //                     height: DEVICE_HEIGHT * 0.05,
                  //                     fit: BoxFit.cover,
                  //                   ),
                  //                   SizedBox(height: DEVICE_HEIGHT * 0.013),
                  //                   CustomText(
                  //                     text: e['title'],
                  //                     fontSize: 12,
                  //                     type: CustomTextType.button,
                  //                     color: const Color(
                  //                       AppColors.colorSpecialtiesTitle,
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           ),
                  //         ),
                  //       );
                  //     }).values,
                  //   ],
                  // ),
                ),
              ),
            ),
            Btn(
              style: controller.selectedSpecialtyIndex != -1
                  ? ElevatedButton.styleFrom(
                      backgroundColor: const Color(AppColors.colorLineAndText),
                      padding: EdgeInsets.symmetric(
                        vertical: DEVICE_HEIGHT * 0.02,
                      ),
                    )
                  : ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(114, 0, 123, 189),
                      padding: EdgeInsets.symmetric(
                        vertical: DEVICE_HEIGHT * 0.02,
                      ),
                    ),
              onPressed: controller.selectedSpecialtyIndex != -1
                  ? () {
                      final int selectedIndex =
                          controller.selectedSpecialtyIndex;
                      showSuccessDialog(
                        title: 'success_send'.tr,
                        message: 'thank_you'.tr,
                        controller,
                        context,
                        scheduleIndex: selectedIndex,
                      );
                    }
                  : null,
              text: 'send'.tr,
            ),
          ],
        );
      },
    );
  }
}
