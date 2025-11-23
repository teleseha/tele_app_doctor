import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import '../../general_exports.dart';

enum CustomInputType { normal , mobile }

class CustomInput extends StatelessWidget {
  const CustomInput({
    super.key,
    this.title,
    this.inputType = CustomInputType.normal,
    this.hint,
    this.controller,
    this.showValidMessage,
    this.textIsValid,
    this.widthContainer = 0.85,
    this.colorLabel,
    this.keyboardType,
    this.icon,
    this.suffixIconPath,
    this.bottomSpacing = 0.02,
    this.fontSize = 16,
    this.readOnly = false,
    this.onTap,
    this.sizespace = 0.021,
    this.paddingVertical = 0.051,
    this.border,
    this.maxLines,
    this.radius = 10,
    this.onSuffixIconTap,
    this.onPhoneNumberChange,
    this.onDialCodeChange
  });

  final String? title;
  final String? hint;
  final CustomInputType? inputType;
  final TextEditingController? controller;
  final bool? showValidMessage;
  final String? textIsValid;
  final double widthContainer;
  final int? colorLabel;
  final TextInputType? keyboardType;
  final String? icon;
  final String? suffixIconPath;
  final double bottomSpacing;
  final double fontSize;
  final bool readOnly;
  final Function? onTap;
  final double? sizespace;
  final double paddingVertical;
  final Border? border;
  final int? maxLines;
  final double? radius;
  final VoidCallback? onSuffixIconTap;
  final ValueChanged<String>? onPhoneNumberChange;
  final ValueChanged<String>? onDialCodeChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CustomText(
          text: title,
          type: CustomTextType.title,
          fontSize: fontSize,
          color: Color(colorLabel!),
        ),
        SizedBox(height: DEVICE_HEIGHT * sizespace!),
        if(inputType == CustomInputType.normal)
          Container(
            width: DEVICE_WIDTH * widthContainer,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(AppColors.colorWhite),
                width: 0.8,
              ),
            ),
            child: TextFormField(
              scrollPadding: const EdgeInsets.only(bottom: 150),
              keyboardAppearance: Brightness.light,
              onTap: () {
                onTap?.call();
              },
              readOnly: readOnly,
              keyboardType: keyboardType,
              controller: controller,
              decoration: InputDecoration(
                suffixIcon: suffixIconPath != null
                    ? GestureDetector(
                  onTap: onSuffixIconTap,
                  child: SizedBox(
                    width: DEVICE_WIDTH * 0.1,
                    child: Center(
                      child: SvgPicture.asset(
                        suffixIconPath!,
                        width: DEVICE_WIDTH * 0.02,
                        height: DEVICE_HEIGHT * 0.02,
                      ),
                    ),
                  ),
                )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: DEVICE_HEIGHT * 0.024,
                  vertical: DEVICE_WIDTH * paddingVertical,
                ),
                hintText: hint,
                hintStyle: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w400,
                  color: const Color(
                    AppColors.colorHintText,
                  ).withValues(alpha: 20),
                ),
              ),
            ),
          )
        else if(inputType == CustomInputType.mobile)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(AppColors.colorWhite),
                width: 0.8,
              ),
            ),
            child: Directionality(
              textDirection: TextDirection.ltr, // هنا تحدد LTR
              child: InternationalPhoneNumberInput(
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.DROPDOWN,
                  useEmoji: true,
                  trailingSpace: false,
                ),
                initialValue: PhoneNumber(isoCode: 'EG'),
                onInputChanged: (PhoneNumber number) {
                  String n = number.phoneNumber.toString().replaceAll(number.dialCode.toString(), '');
                  if (n.startsWith('0')) {
                    n = n.replaceFirst('0', '');
                  }
                  onPhoneNumberChange?.call(n);
                  onDialCodeChange?.call(number.dialCode.toString());
                },
                formatInput: false,
                inputDecoration: const InputDecoration(

                  border: InputBorder.none,
                  hintText: '10xxxxxxxxxx',
                ),
              ),
            ),
          ),
        if (showValidMessage!) SizedBox(height: DEVICE_HEIGHT * 0.0115),
        if (showValidMessage!)
          CustomText(
            text: textIsValid!,
            type: CustomTextType.title,
            fontSize: 11,
            color: const Color(AppColors.colorError),
          ),
        SizedBox(height: DEVICE_HEIGHT * bottomSpacing),
      ],
    );
  }
}
