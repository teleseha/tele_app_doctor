import 'package:flutter_svg/svg.dart';

import '../../general_exports.dart';

class Logo extends StatelessWidget {
  Logo({super.key, this.iconBackTrueOrFalse = true});

  bool iconBackTrueOrFalse;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';

    return Container(
      width: DEVICE_WIDTH * 0.9,
      child: Row(
        mainAxisAlignment: iconBackTrueOrFalse
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        children: <Widget>[
          if (iconBackTrueOrFalse)
            GestureDetector(
              onTap: () => Get.back(),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(isArabic ? 0 : 3.1416),
                child: SvgPicture.asset(
                  iconBack,
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                  // ignore: deprecated_member_use
                  color: Colors.black,
                ),
              ),
            ),
          SvgPicture.asset(
            iconLogoLogin,
            width: 142,
            height: 44,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 0),
        ],
      ),
    );
  }
}
