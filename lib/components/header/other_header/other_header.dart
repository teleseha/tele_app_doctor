import 'package:flutter_svg/flutter_svg.dart';

import '../../../general_exports.dart';

class OtherHeader extends StatelessWidget {
  const OtherHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';

    final BottomNavController bottomController = Get.find();
    final ChangeParamContentAndNextPage change = Get.find();
    return Container(
      width: DEVICE_WIDTH,
      padding: EdgeInsets.symmetric(horizontal: DEVICE_WIDTH * 0.07),
      margin: EdgeInsets.only(top: DEVICE_HEIGHT * 0.09),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          GestureDetector(
            onTap: () {
              switch (change.goToComponentHeader) {
                case 'symptoms':
                  change.changeComponent('reception');
                  break;
                case 'specialization':
                  change.changeComponent('symptoms');
                  break;
                default:
                  change.changeComponent('HomePage');
                  bottomController.selectedIndexBottomNav.value = 2;
                  bottomController.update();
              }
              change.update();
            },
            child: Directionality(
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              child: Row(
                children: <Widget>[
                  Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(isArabic ? 0 : 3.1416),
                    child: SvgPicture.asset(
                      iconBack,
                      width: DEVICE_WIDTH * 0.034,
                      height: DEVICE_HEIGHT * 0.034,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: DEVICE_WIDTH * 0.22),
                  const LogoHome(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
