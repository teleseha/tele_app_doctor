import 'package:dio/dio.dart';
import '../../../general_exports.dart' hide FormData;

class Specialty {
  Specialty({required this.id, required this.name});
  final int id;
  final String name;
}

class Drug {

  factory Drug.fromJson(Map<String, dynamic> json) {
    return Drug(
      name: json['name'] ?? '',
      composition: json['composition'] ?? '',
    );
  }
  Drug({required this.name, required this.composition});
  final String name;
  final String composition;
}

class PrescriptionController extends GetxController {
  bool isFormValid = false;
  TextEditingController notesController = TextEditingController();
  bool showNotesError = false;
  final TextEditingController dosageController = TextEditingController();
  bool showDosageController = false;
  String textBtnSaveOrNext = 'save'.tr;
  bool isLoading = false;
  String? accessToken;
  LocalStorage localStorage = LocalStorage();
  String? selectedSpecialty;
  Drug? selectedDrug;

  final ChangeParamContentAndNextPage change = Get.find();

  List<PrescriptionItem> prescriptions = <PrescriptionItem>[PrescriptionItem()];

  @override
  void onInit() {
    super.onInit();
    notesController.addListener(() {
      checkFormValidity();
    });
    _listPrescription();
    // ignore: unused_local_variable
    for (final PrescriptionItem item in prescriptions) {
      // item.dosageController.addListener(() {
      //   checkFormValidity();
      // });
    }
  }

  List<Drug> listDrugs = <Drug>[];
  // ignore: always_specify_types
  Future<void> _listPrescription() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: drug,
      className: '',
      formatResponse: true,
      header: <String, dynamic>{'Authorization': 'Bearer $accessToken'},
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        // ignore: always_specify_types
        listDrugs = (response as List)
            // ignore: always_specify_types
            .map((item) => Drug.fromJson(item))
            .toList();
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
    // (PrescriptionItem item) =>
    // item.selectedSpecialty != null &&
    // item.dosageController.text.trim().isNotEmpty,
    // );
    update();
  }

  // void addPrescription() {
  //   // final PrescriptionItem item = PrescriptionItem();
  //   // item.dosageController.addListener(() {
  //   //   checkFormValidity();
  //   // });
  //   prescriptions.add(item);
  //   update();
  // }

  // void updateSpecialty(int index, Specialty newSpecialty) {
  //   prescriptions[index].selectedSpecialty = newSpecialty;
  //   checkFormValidity();
  //   update();
  // }

  Future<void> savePrescriptions() async {
    // showDosageController = dosageController.text.isEmpty;

    // update();

    // if (hasError || showDosageController) {
    //   return;
    // }

    final FormData formData = FormData.fromMap(<String, dynamic>{
      meetingId: '0',
      medicineList: <String, String?>{
        keyName: selectedSpecialty,
        instructions: 'string',
        dosage: dosageController.text,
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
      path: prescription,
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

  // void savePrescriptions() {
  //   // if (!isFormValid) {
  //   //   consoleLog('Form is not valid. Cannot save.');
  //   //   return;
  //   // }

  //   // if (notesController.text.trim().isEmpty) {
  //   //   consoleLog('Notes is empty, but it is optional.');
  //   // }

  //   // for (int i = 0; i < prescriptions.length; i++) {
  //   //   final PrescriptionItem item = prescriptions[i];
  //   //   // if (item.selectedSpecialty == null ||
  //   //   //     item.dosageController.text.trim().isEmpty) {
  //   //   //   consoleLog('Prescription #$i is incomplete!');
  //   //   //   continue;
  //   //   // }
  //   //   consoleLog('Prescription #$i:');
  //   //   consoleLog('Specialty: ${item.selectedSpecialty!.name}');
  //   //   // consoleLog('Dosage: ${item.dosageController.text}');
  //   // }
  //   // textBtnSaveOrNext = 'next'.tr;
  //   // update();
  //   // if (textBtnSaveOrNext == 'next'.tr) {
  //   //   change.goToComponentHeader = 'rays';
  //   //   change.update();
  //   // }
  // }
}

class PrescriptionItem {
  PrescriptionItem() {
    // dosageController.addListener(() {
    //   dosage = dosageController.text;
    // });
  }
  Specialty? selectedSpecialty;
  String dosage = '';
}
