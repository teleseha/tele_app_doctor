import 'package:flutter_svg/svg.dart';

import '../../general_exports.dart';

class Btn extends StatelessWidget {
  const Btn({
    super.key,
    this.text,
    this.color,
    this.onPressed,
    this.style,
    this.colorText,
    this.customWidth = 0.9,
    this.customHeight = 0.055,
    this.size = 20,
    this.icon,
    this.colorIcon,
    this.type,
    this.isLoading = false,
  });

  final String? text;
  final Color? color;
  final Function? onPressed;
  final ButtonStyle? style;
  final Color? colorText;
  final double? customWidth;
  final double? customHeight;
  final double? size;
  final String? icon;
  final CustomTextType? type;
  final Color? colorIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: DEVICE_WIDTH * customWidth!,
      height: DEVICE_HEIGHT * customHeight!,
      child: ElevatedButton(
        style:
            style ??
            ElevatedButton.styleFrom(
              backgroundColor: isLoading
                  ? const Color.fromARGB(96, 0, 123, 189)
                  : color ?? const Color(AppColors.colorLineAndText),
              padding: EdgeInsets.symmetric(vertical: DEVICE_HEIGHT * 0.02),
            ),
        onPressed: isLoading ? null : () => onPressed?.call(),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  CustomText(
                    text: text,
                    type: type ?? CustomTextType.button,
                    fontSize: size,
                    color:
                        colorText ??
                        const Color(AppColors.colorWhiteSelectedType),
                  ),
                  const SizedBox(width: 10),
                  SvgPicture.asset(
                    icon!,
                    width: DEVICE_WIDTH * 0.023,
                    height: DEVICE_HEIGHT * 0.023,
                    // ignore: deprecated_member_use
                    color:
                        colorIcon ??
                        const Color(AppColors.colorWhiteSelectedType),
                  ),
                ],
              )
            : CustomText(
                text: text,
                type: CustomTextType.button,
                fontSize: size,
                color:
                    colorText ?? const Color(AppColors.colorWhiteSelectedType),
              ),
      ),
    );
  }
}
