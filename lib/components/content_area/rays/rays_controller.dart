import 'package:dio/dio.dart';
import '../../../general_exports.dart' hide FormData;

// ignore: camel_case_types
class nameRay {
  nameRay({required this.id, required this.name});
  final int id;
  final String name;
}

class RaysController extends GetxController {
  bool isFormValid = false;
  TextEditingController notesController = TextEditingController();
  bool showNotesError = false;
  final TextEditingController dosageController = TextEditingController();
  bool showDosageController = false;
  bool isLoading = false;
  String? accessToken;
  LocalStorage localStorage = LocalStorage();
  String textBtnSaveOrNext = 'save'.tr;
  String? selectednameRay;

  final ChangeParamContentAndNextPage change = Get.find();

  List<nameRay> listNameRay = <nameRay>[
    nameRay(id: 1, name: 'قلب'),
    nameRay(id: 2, name: 'حبوب'),
    nameRay(id: 3, name: 'قلب'),
  ];

  // List<RaysItem> prescriptions = <RaysItem>[RaysItem()];

  @override
  void onInit() {
    super.onInit();
    notesController.addListener(() {
      checkFormValidity();
    });
    _radiologicalExamination();
    // for (final RaysItem item in prescriptions) {
    //   item.dosageController.addListener(() {
    //     checkFormValidity();
    //   });
    // }
  }

  Future<void> _radiologicalExamination() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: myRadiologicalExamination,
      className: '',
      formatResponse: true,
      header: <String, dynamic>{
        'Authorization': 'Bearer $accessToken',
      },
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        update();
        return null;
      },
    );
  }

  Future<void> saveRays() async {

    // showDosageController = dosageController.text.isEmpty;

    // update();

    // if (hasError || showDosageController) {
    //   return;
    // }

    final FormData formData = FormData.fromMap(<String, dynamic>{
      meetingId: '0',
      Examinations: <String, String?>{
        keyName: selectednameRay,
        position: dosageController.text,
      },
      notes: notesController.text,
    });

    for (MapEntry<String, String> field in formData.fields) {
      consoleLog('Key: ${field.key}, Value: ${field.value}');
    }

    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: myRadiologicalExaminationRequest,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      header: <String, dynamic>{
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'multipart/form-data',
      },
      body: formData,
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        // nonListAppointmentRequest();
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        update();
        return null;
      },
    );
  }

  void checkFormValidity() {
    // isFormValid = prescriptions.every(
    //   (RaysItem item) =>
    //       item.selectednameRay != null &&
    //       item.dosageController.text.trim().isNotEmpty,
    // );
    update();
  }

  void addPrescription() {
    final RaysItem item = RaysItem();
    item.dosageController.addListener(() {
      checkFormValidity();
    });
    // prescriptions.add(item);
    update();
  }

  void updatenameRay(int index, nameRay newnameRay) {
    // prescriptions[index].selectednameRay = newnameRay;
    checkFormValidity();
    update();
  }

  void savePrescriptions() {
    if (!isFormValid) {
      consoleLog('Form is not valid. Cannot save.');
      return;
    }

    if (notesController.text.trim().isEmpty) {
      consoleLog('Notes is empty, but it is optional.');
    }

    // for (int i = 0; i < prescriptions.length; i++) {
    //   final RaysItem item = prescriptions[i];
    //   if (item.selectednameRay == null ||
    //       item.dosageController.text.trim().isEmpty) {
    //     consoleLog('Prescription #$i is incomplete!');
    //     continue;
    //   }
    //   consoleLog('Prescription #$i:');
    //   consoleLog('nameRay: ${item.selectednameRay!.name}');
    //   consoleLog('Dosage: ${item.dosageController.text}');
    // }
    textBtnSaveOrNext = 'next'.tr;
    update();
    if (textBtnSaveOrNext == 'next'.tr) {
      change.goToComponentHeader = 'analays';
      change.update();
    }
  }
}

class RaysItem {
  RaysItem() {
    dosageController.addListener(() {
      dosage = dosageController.text;
    });
  }
  nameRay? selectednameRay;
  String dosage = '';
  final TextEditingController dosageController = TextEditingController();
}
