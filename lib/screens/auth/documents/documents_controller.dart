// import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';

import 'package:dio/dio.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:pattern_dots/pattern_dots.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:pattern_dots/pattern_dots.dart';

import '../../../general_exports.dart' hide MultipartFile, FormData;

class DocumentsController extends GetxController
{
  bool isLoading = false;

  final ImagePicker picker = ImagePicker();

  final File? nationalIdFile = null;
  final TextEditingController nationalIdNameController = TextEditingController();
  final TextEditingController nationalIdErrorController = TextEditingController();

  List<File?> selectedImages = List<File?>.filled(5, null);
  List<String> get uploadStatusTexts => List<String>.generate(5, (int index) {
    if (selectedImages[index] != null) {
      return 'upload_image_success'.tr;
    }
    return 'upload_image'.tr;
  });
  List<String> uploadStatusIcons = <String>[
    iconUpload,
    iconUpload,
    iconUpload,
    iconUpload,
    iconUpload,
  ];

  Future<void> uploadImage(int index) async {
    final XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      selectedImages[index] = File(pickedFile.path);
      uploadStatusTexts[index] = pickedFile.name;
      uploadStatusIcons[index] = iconUpload;
      update();
    }
  }

  Future<void> doctorCertificate() async {
    bool allImagesValid = selectedImages.every((img) => img != null);

    if (!allImagesValid) {
      Get.snackbar(
        'خطأ',
        'يجب رفع جميع الصور قبل الإرسال',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (selectedImages.every((File? img) => img == null)) {
      Get.snackbar(
        'خطأ',
        'الرجاء رفع صورة واحدة على الأقل قبل الإرسال',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading = true;
    update();

    final List<String> imageKeys = <String>[
      nationalId,
      bachelorCerificate,
      exelenceCertificate,
      medicalSyndicateId,
      medicalLicense,
    ];

    final AuthStorageController authStorageController = Get.find();

    final Map<String, dynamic> formDataMap = <String, dynamic>{
      myDoctorId: authStorageController.doctorId ,
    };

    for (int i = 0; i < selectedImages.length; i++) {
      final File? image = selectedImages[i];
      if (image != null) {
        final String fileName = image.path.split('/').last;
        final String mimeType = lookupMimeType(image.path) ?? 'image/png';

        formDataMap[imageKeys[i]] = await MultipartFile.fromFile(
          image.path,
          filename: fileName,
          contentType: MediaType(
            mimeType.split('/')[0],
            mimeType.split('/')[1],
          ),
        );
      }
    }

    final FormData formData = FormData.fromMap(formDataMap);

    await ApiRequest(
      path: myDoctorCertificate,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      header: {
        'Content-Type': 'multipart/form-data',
      },
      body: formData,
    ).request(
      // ignore: always_specify_types
      onSuccess: (data, response) {
        uploadStatusTexts.fillRange(0, uploadStatusTexts.length, 'تم الرفع');
        uploadStatusIcons.fillRange(0, uploadStatusIcons.length, iconCheck);
        isLoading = false;
        Get.toNamed(
          routeSuccess,
          arguments: <String, String>{
            'title': 'send_documents'.tr,
            'message': 'review_take_place'.tr,
            'textBtn': 'ok'.tr,
            // 'nextRoute': routeAppointments,
            'nextRoute': routeDocuments,
          },
        );
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        Get.snackbar('فشل', 'حدث خطأ أثناء رفع الملفات');
        update();
        return null;
      },
    );

    isLoading = false;
    update();
  }
}