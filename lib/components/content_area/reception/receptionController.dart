import '../../../general_exports.dart';

class ReceptionContentController extends GetxController {
  // ignore: always_specify_types
  final List reception = <Map<String, dynamic>>[
    <String, dynamic>{
      'title': 'number_condition'.tr,
      'image': imageCases,
      'userName': 'name_user'.tr,
      'age': 'age'.tr,
      'symptoms': <String>['sub_symptoms'.tr, 'sub_symptoms'.tr],
      'medicalHistory': <Map<String, Object>>[
        <String, Object>{
          'title': 'chronic_diseases'.tr,
          'items': <Map<String, String>>[
            <String, String>{
              'name': 'sub_one_symptoms'.tr,
              'details': 'details_one_symptoms'.tr,
            },
            <String, String>{
              'name': 'chronic_diseases'.tr,
              'details': 'details_one_symptoms'.tr,
            },
          ],
        },
        <String, Object>{
          'title': 'chronic_diseases'.tr,
          'items': <Map<String, String>>[
            <String, String>{
              'name': 'sub_one_symptoms'.tr,
              'details': 'details_one_symptoms'.tr,
            },
            <String, String>{
              'name': 'chronic_diseases'.tr,
              'details': 'details_one_symptoms'.tr,
            },
          ],
        },
      ],
    },
  ];
}
