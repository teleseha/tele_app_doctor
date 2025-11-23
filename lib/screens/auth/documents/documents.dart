import 'package:flutter_svg/svg.dart';

import '../../../../general_exports.dart';
import 'documents_controller.dart';

class Documents extends StatelessWidget {
  Documents({super.key});

  final DocumentsController controller = DocumentsController();

  @override
  Widget build(BuildContext context) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(
                vertical: DEVICE_HEIGHT * 0.075,
                horizontal: DEVICE_WIDTH * 0.03,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Logo(),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.14),
                  Container(
                    alignment: Alignment.center,
                    child: CustomText(
                      text: 'create_account'.tr,
                      type: CustomTextType.title,
                      fontSize: 24,
                      color: const Color(AppColors.colorTextBlue),
                    ),
                  ),
                  const SizedBox(height: 44),
                  CustomText(
                    text: 'uploading_documents'.tr,
                    fontSize: 14,
                    type: CustomTextType.title,
                    color: const Color(AppColors.colorTextBlue),
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.037),
                  buildUploadCard(
                    index: 0,
                    controller: controller,
                    title: 'id_card'.tr,
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.037),
                  buildUploadCard(
                    index: 1,
                    controller: controller,
                    title: 'bachelor_degree_image'.tr,
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.037),
                  buildUploadCard(
                    index: 2,
                    controller: controller,
                    title: 'excellence_certificate'.tr,
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.037),
                  buildUploadCard(
                    index: 3,
                    controller: controller,
                    title: 'union_card'.tr,
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.037),
                  buildUploadCard(
                    index: 4,
                    controller: controller,
                    title: 'practicing_the_profession'.tr,
                  ),
                  SizedBox(height: DEVICE_HEIGHT * 0.08),
                  Container(
                    alignment: Alignment.center,
                    child: Btn(
                      onPressed: () {
                        controller.doctorCertificate();
                      },
                      // onPressed: controller.isAllDocumentsUploaded
                      //     ? () {
                      //         controller.logUploadedImages();
                      //       }
                      //     : null,
                      // style: controller.isAllDocumentsUploaded
                      //     ? null
                      //     : ElevatedButton.styleFrom(
                      //         backgroundColor: const Color.fromARGB(
                      //           83,
                      //           0,
                      //           123,
                      //           189,
                      //         ),
                      //         padding: EdgeInsets.symmetric(
                      //           vertical: DEVICE_HEIGHT * 0.02,
                      //         ),
                      //       ),
                      text: 'next'.tr,
                      isLoading: controller.isLoading,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
  }
}

Widget buildUploadCard({
  required int index,
  required DocumentsController controller,
  required String title,
}) {
  return GestureDetector(
    onTap: () async {
       await controller.uploadImage(index);
      // controller.pickImage(false, index);
    },
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CustomText(
          text: title,
          fontSize: 12,
          type: CustomTextType.title,
          color: const Color(AppColors.colorTitleDoppler),
        ),
        SizedBox(height: DEVICE_HEIGHT * 0.02),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(AppColors.colorBordercheck)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              CustomText(
                text: controller.uploadStatusTexts[index],
                fontSize: 12,
                type: CustomTextType.title,
                color: const Color(AppColors.colorLineAndText),
              ),
              SvgPicture.asset(
                controller.uploadStatusIcons[index],
                // ignore: always_specify_types
                key: ValueKey(controller.uploadStatusIcons[index]),
                width: DEVICE_WIDTH * 0.1,
                height: DEVICE_HEIGHT * 0.02,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
