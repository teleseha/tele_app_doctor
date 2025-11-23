import 'package:dio/dio.dart';
import '../../../general_exports.dart' hide FormData;

// ignore: camel_case_types
class analays {
  analays({required this.id, required this.name});
  final int id;
  final String name;
}

class AnalaysController extends GetxController {
  bool isFormValid = false;
  bool isFormValidSkipe = true;
  TextEditingController notesController = TextEditingController();
  bool showNotesError = false;
  bool isLoading = false;
  String? accessToken;
  LocalStorage localStorage = LocalStorage();
  String textBtnSaveOrNext = 'save'.tr;
  String? selectednameAnalays;

  final ChangeParamContentAndNextPage change = Get.find();

  List<analays> listanalays = <analays>[
    analays(id: 1, name: 'قلب'),
    analays(id: 2, name: 'حبوب'),
    analays(id: 3, name: 'قلب'),
  ];

  List<AnalaysesItem> prescriptions = <AnalaysesItem>[AnalaysesItem()];

  @override
  void onInit() {
    super.onInit();
    // notesController.addListener(() {
    //   checkFormValidity();
    // });
    _analayses();
  }

  Future<void> _analayses() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: labAnalysis,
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

  Future<void> saveAnalsyes() async {
    // showDosageController = dosageController.text.isEmpty;

    // update();

    // if (hasError || showDosageController) {
    //   return;
    // }

    final FormData formData = FormData.fromMap(<String, dynamic>{
      meetingId: '0',
      analysisList: <String, String?>{keyName: selectednameAnalays},
      notes: notesController.text,
    });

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
    isFormValid = prescriptions.every(
      (AnalaysesItem item) => item.selectedanalays != null,
    );
    update();
  }

  void addPrescription() {
    final AnalaysesItem item = AnalaysesItem();
    prescriptions.add(item);
    update();
  }

  void updateanalays(int index, analays newanalays) {
    prescriptions[index].selectedanalays = newanalays;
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

    for (int i = 0; i < prescriptions.length; i++) {
      final AnalaysesItem item = prescriptions[i];
      if (item.selectedanalays == null) {
        consoleLog('Prescription #$i is incomplete!');
        continue;
      }
      consoleLog('Prescription #$i:');
      consoleLog('analays: ${item.selectedanalays!.name}');
    }
    if (textBtnSaveOrNext == 'send'.tr) {
      isFormValidSkipe = false;
      Get.snackbar('success_pixel_image'.tr, 'success_save'.tr);
      update();
    }
    textBtnSaveOrNext = 'send'.tr;
    update();
  }
}

class AnalaysesItem {
  analays? selectedanalays;
  String dosage = '';
}
