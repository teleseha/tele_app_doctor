import 'package:flutter_svg/svg.dart';

import '../general_exports.dart';

void showSuccessDialog(
  dynamic controller,
  BuildContext context, {
  int? scheduleIndex,
  int? caseIndex,
  VoidCallback? onConfirm,
  String? title,
  String? message,
  int? id,
}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: const Color(AppColors.colorPointerborder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: DEVICE_WIDTH,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Align(
                    child: TweenAnimationBuilder<double>(
                      // ignore: always_specify_types
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutBack,
                      builder:
                          (BuildContext context, double value, Widget? child) {
                            return Transform.scale(
                              scale: value,
                              child: Container(
                                width: 80,
                                height: 80,
                                decoration: const BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                            );
                          },
                    ),
                  ),
                  Positioned(
                    top: 5,
                    left: 10,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: SvgPicture.asset(iconClose),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.014),
            CustomText(
              textAlign: TextAlign.center,
              text: title,
              fontSize: 16,
              type: CustomTextType.title,
              color: const Color(AppColors.colorLineAndText),
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.014),
            if (message != null)
              CustomText(
                textAlign: TextAlign.center,
                text: message,
                fontSize: 14,
                type: CustomTextType.title,
                color: const Color(AppColors.colorTitleDoppler),
              )
            else
              const SizedBox.shrink(),
            SizedBox(height: DEVICE_HEIGHT * 0.014),
            Btn(
              type: CustomTextType.styleButton,
              colorText: const Color(AppColors.colorWhiteSelectedType),
              size: 12,
              customWidth: 0.55,
              onPressed: () {
                if (onConfirm != null) {
                  onConfirm();
                } else if (scheduleIndex != null && caseIndex != null) {
                  controller.removeCase(scheduleIndex, caseIndex);
                }
                Get.back();
                if (Navigator.canPop(context)) {
                  Get.back();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppColors.colorLineAndText),
                padding: EdgeInsets.symmetric(vertical: DEVICE_HEIGHT * 0.002),
              ),
              text: 'ok'.tr,
            ),
          ],
        ),
      );
    },
  );
}
