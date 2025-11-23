// ignore: depend_on_referenced_packages
import 'package:dio/dio.dart';
import '../../../general_exports.dart' hide FormData;

class AppointmentsController extends GetxController {
  int isSelected = 0;
  DateTime selectedDate = DateTime.now();
  TextEditingController dateController = TextEditingController();
  bool showdateStepThreeControllerError = false;
  TextEditingController fromController = TextEditingController();
  bool showFromError = false;
  TextEditingController toController = TextEditingController();
  bool showToError = false;
  TextEditingController numberController = TextEditingController();
  bool showNumberError = false;
  List<Map<String, dynamic>> appointments = <Map<String, dynamic>>[];

  // List<Map<String, dynamic>> appointmentsRepeated = <Map<String, dynamic>>[];

  bool isShowCard = false;
  String? accessToken;
  bool isLoading = false;
  bool isLoadingDelete = false;
  LocalStorage localStorage = LocalStorage();

  String selectedValue = 'saturday';
  String selectedValueRepeated = 'saturday';

  bool showDayError = false;

  bool isEditing = false;
  List<bool> showSaveORUpdateBtnList = <bool>[];

  List<bool> showSaveORUpdateBtnListRepeated = <bool>[];
  List<String> textBtnList = <String>[];

  int? editingIndex;

  // update data
  TextEditingController dateControllerUpdate = TextEditingController();
  // List<TextEditingController> dateControllerUpdate = <TextEditingController>[];
  TextEditingController fromControllerUpdate = TextEditingController();
  // List<TextEditingController> fromControllerUpdate = <TextEditingController>[];
  TextEditingController toControllerUpdate = TextEditingController();
  // List<TextEditingController> toControllerUpdate = <TextEditingController>[];
  // List<TextEditingController> numberControllerUpdate =
  //     <TextEditingController>[];
  TextEditingController numberControllerUpdate = TextEditingController();
  // List<TextEditingController> numberControllerUpdate =
  //     <TextEditingController>[];
  // update data

  // Repeated data
  TextEditingController fromRepeatedController = TextEditingController();
  bool showFromRepeatedError = false;
  TextEditingController toRepeatedController = TextEditingController();
  bool showToRepeatedError = false;
  TextEditingController numberRepeatedController = TextEditingController();
  bool showNumberRepeatedError = false;
  // Repeated data

  // Repeated update
  // TextEditingController fromControllerUpdateRepeated = TextEditingController();
  // TextEditingController toControllerUpdateRepeated = TextEditingController();
  // TextEditingController numberControllerUpdateRepeated =
  //     TextEditingController();

  // Repeated update

  @override
  Future<void> onInit() async {
    super.onInit();
    await listAppointmentRequest();
  }

  final List<String> tabs = <String>[
    'non_repeating_appointments'.tr,
    'recurring_appointments'.tr,
  ];

  double calculateWidth(String text) {
    return text.length * 2 + 1;
  }

  final List<String> listDays = <String>[
    'saturday',
    'sunday',
    'monday',
    'tuesday',
    'wednesday',
    'thursday',
  ];
  void updateSelected(String newValue) {
    selectedValue = newValue;
    update();
  }

  void updateSelectedRepeated(String newValue) {
    selectedValueRepeated = newValue;
    update();
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      selectedDate = picked;
      final String formattedDate =
          '${picked.day.toString().padLeft(2, '0')}-'
          '${picked.month.toString().padLeft(2, '0')}-'
          '${picked.year}';
      dateController.text = formattedDate;
      update();
    } else {
      consoleLog('❌ Date picker dismissed');
    }
  }

  Future<void> createAppointments() async {
    final bool hasError = false;

    final RegExp timeRegex = RegExp(r'^([01]\d|2[0-3]):[0-5]\d:[0-5]\d$');

    final String fromText = fromController.text.trim();
    final String toText = toController.text.trim();

    showFromError = fromText.isEmpty || !timeRegex.hasMatch(fromText);
    showToError = toText.isEmpty || !timeRegex.hasMatch(toText);

    showdateStepThreeControllerError = dateController.text.isEmpty;
    showNumberError = numberController.text.isEmpty;

    update();

    if (hasError ||
        showdateStepThreeControllerError ||
        showFromError ||
        showToError ||
        showNumberError) {
      return;
    }

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    final FormData formData = FormData.fromMap(<String, dynamic>{
      myDate: dateController.text.trim(),
      start: fromController.text.trim(),
      end: toController.text.trim(),
      capacity: numberController.text.trim(),
      myDoctorId: storageDoctor,
    });

    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: doctorsession,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      header: <String, dynamic>{
        'Content-Type': 'multipart/form-data',
      },
      body: formData,
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        nonListAppointmentRequest();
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

  // ignore: always_specify_types
  List nonListAppointment = <dynamic>[];
  // ignore: always_specify_types
  Future<void> nonListAppointmentRequest() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    await ApiRequest(
      path: '$doctorsessionEditable/$storageDoctor',
      className: '',
      formatResponse: true,
      header: <String, dynamic>{
      },
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        nonListAppointment = response;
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

  Future<void> createAppointmentsRepeated() async {
    final bool hasError = false;

    final RegExp timeRegex = RegExp(r'^([01]\d|2[0-3]):[0-5]\d:[0-5]\d$');

    final String fromText = fromRepeatedController.text.trim();
    final String toText = toRepeatedController.text.trim();

    showFromError = fromText.isEmpty || !timeRegex.hasMatch(fromText);
    showToError = toText.isEmpty || !timeRegex.hasMatch(toText);

    showFromRepeatedError = fromRepeatedController.text.isEmpty;
    showToRepeatedError = toRepeatedController.text.isEmpty;
    showNumberRepeatedError = numberRepeatedController.text.isEmpty;

    update();

    if (hasError ||
        showFromRepeatedError ||
        showFromError ||
        showNumberRepeatedError ||
        showToRepeatedError) {
      return;
    }

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    final FormData formData = FormData.fromMap(<String, dynamic>{
      day: selectedValueRepeated,
      startTime: fromRepeatedController.text.trim(),
      endTime: toRepeatedController.text.trim(),
      capacity: numberRepeatedController.text.trim(),
      myDoctorId: storageDoctor,
    });

    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: doctorSchedule,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      header: <String, dynamic>{
        'Content-Type': 'multipart/form-data',
      },
      body: formData,
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        Get.snackbar(
          'error'.tr,
          'is_vaild_error'.tr,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        update();
        return null;
      },
    );
  }

  // ignore: always_specify_types
  List listAppointment = <dynamic>[];
  // ignore: always_specify_types
  Future<void> listAppointmentRequest() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    await ApiRequest(
      path: '$doctorSchedule/$storageDoctor',
      className: '',
      formatResponse: true,
      header: <String, dynamic>{
      },
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        listAppointment = response;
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

  void clickSavedAppointment(int index) {
    Get.snackbar('success_pixel_image'.tr, 'success_save'.tr);
    showSaveORUpdateBtnList[index] = false;
    textBtnList[index] = 'update'.tr;
    editingIndex = index;
    isEditing = true;
    update();
  }

  Future<void> updateAppointment() async {
    isLoading = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    await ApiRequest(
      path: '$doctorsession/1',
      className: '',
      formatResponse: true,
      method: ApiMethods.put,
      body: <String, dynamic>{
        smallDate: dateControllerUpdate.text.trim(),
        smallStart: fromControllerUpdate.text.trim(),
        smallEnd: toControllerUpdate.text.trim(),
        smallCapacity: numberControllerUpdate.text.trim(),
        mySmaillDoctorId: storageDoctor,
      },
      header: <String, dynamic>{
        'Content-Type': 'multipart/from-data',
      },
    ).request(
      onSuccess: (dynamic data, dynamic response) {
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

  Future<void> updateAppointmentRepeated(
    int id,
    String day,
    String smallStart,
    String smallEnd,
    String smallCapacity,
  ) async {
    isLoading = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? doctorIdStr = await localStorage.readFromStorage(
      storageDoctorId,
    );
    final int? storageDoctor = doctorIdStr != null
        ? int.tryParse(doctorIdStr)
        : null;

    final Map<String, dynamic> bodyData = <String, dynamic>{
      'doctorScheduleId': id,
      'day': day,
      'smallStart': smallStart,
      'smallEnd': smallEnd,
      'smallCapacity': smallCapacity,
      'mySmaillDoctorId': storageDoctor,
    };

    await ApiRequest(
      path: '$doctorSchedule/$id',
      className: '',
      formatResponse: true,
      method: ApiMethods.put,
      body: bodyData,
      header: <String, dynamic>{
        'Content-Type': 'multipart/from-data',
      },
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        isLoading = false;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        Get.snackbar(
          'error'.tr,
          'is_vaild_error'.tr,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        update();
        return null;
      },
    );
  }

  void clickSavedAppointmentRepeated(int index) {
    // Get.snackbar('success_pixel_image'.tr, 'success_save'.tr);
    // showSaveORUpdateBtnListRepeated[index] = false;
    // textBtnList[index] = 'update'.tr;
    // editingIndex = index;
    // isEditing = true;
    // update();
  }

  Future<void> deleteAppointment(int id) async {
    isLoadingDelete = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: '$doctorsession/$id',
      className: '',
      formatResponse: true,
      method: ApiMethods.delete
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        isLoadingDelete = false;
        Get.snackbar(
          'success_pixel_image'.tr,
          'success_pixel_image'.tr,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoadingDelete = false;
        Get.snackbar(
          'error'.tr,
          'is_vaild_error'.tr,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        update();
        return null;
      },
    );

    // if (index < 0 || index >= appointments.length) {
    //   return;
    // }
    // appointments.removeAt(index);
    // dateControllerUpdate.removeAt(index);
    // fromControllerUpdate.removeAt(index);
    // toControllerUpdate.removeAt(index);
    // numberControllerUpdate.removeAt(index);
    // showSaveORUpdateBtnList.removeAt(index);
    // textBtnList.removeAt(index);
    // update();
  }
}
