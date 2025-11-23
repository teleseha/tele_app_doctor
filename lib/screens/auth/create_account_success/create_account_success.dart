import 'package:flutter_svg/flutter_svg.dart';

import '../../../general_exports.dart';

class CreateAccountSuccess extends StatelessWidget {
  CreateAccountSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: always_specify_types
    final args = Get.arguments ?? <dynamic, dynamic>{};
    final String title = args['title'] ?? 'Success';
    final String message = args['message'] ?? '';
    final String textBtn = args['textBtn'] ?? 'next';
    final String nextRoute = args['nextRoute'] ?? '/';

    return Scaffold(
      body: Container(
        width: DEVICE_WIDTH,
        margin: EdgeInsets.symmetric(
          vertical: DEVICE_HEIGHT * 0.11,
          horizontal: DEVICE_WIDTH * 0.07,
        ),
        child: Column(
          children: <Widget>[
            Logo(iconBackTrueOrFalse: false),
            SizedBox(height: DEVICE_HEIGHT * 0.14),
            SvgPicture.asset(
              successMark,
              width: DEVICE_WIDTH * 0.15,
              height: DEVICE_HEIGHT * 0.15,
              fit: BoxFit.cover,
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.038),
            CustomText(
              text: title,
              fontSize: 22,
              type: CustomTextType.title,
              color: const Color(AppColors.colorTextBlue),
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.04),
            CustomText(
              text: message,
              fontSize: 16,
              type: CustomTextType.button,
              color: const Color(AppColors.colorThinks),
            ),
            SizedBox(height: DEVICE_HEIGHT * 0.035),
            Btn(
              text: textBtn.tr,
              color: const Color(AppColors.colorLineAndText),
              onPressed: () {
                Get.toNamed(nextRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
