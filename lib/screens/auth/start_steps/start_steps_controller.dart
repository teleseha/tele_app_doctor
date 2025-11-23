import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:pattern_dots/pattern_dots.dart';

import '../../../general_exports.dart' hide FormData, MultipartFile;

class StartStepsController extends GetxController {
  int currentStep = 1;
  int numberOfStep = 4;
  bool selectedMaleCode = true;
  List<int> tempSavedPattern = <int>[];
  List<int> inputPattern = <int>[];
  bool isLoading = false;
  String dataPassword = '';
  String? accessToken;
  String? apiDate;
  List<dynamic>? contentSpecialityId;
  String? selectedSpeciality;

  LoginController login = Get.find();

  TextEditingController otpController = TextEditingController();
  TextEditingController textFieldName = TextEditingController();
  LocalStorage localStorage = LocalStorage();

  // step one
  TextEditingController nameController = TextEditingController();
  bool showNameError1 = false;
  TextEditingController consultationFee = TextEditingController();
  bool showconsultationFeeError = false;
  TextEditingController consultationFee1 = TextEditingController();
  bool showconsultationFeeError1 = false;
  TextEditingController publicSpecialties = TextEditingController();
  bool showPublicSpecialtiesErrorNumber = false;
  // step one

  // step tow
  TextEditingController briefAboutYouController = TextEditingController();
  bool showbriefAboutYouError = false;
  TextEditingController addressController = TextEditingController();
  bool showAddressError = false;
  TextEditingController universityController = TextEditingController();
  bool showUniversityError = false;
  TextEditingController practicalExperienceController = TextEditingController();
  bool showpracticalExperienceError = false;
  // TextEditingController clinicalExperienceController = TextEditingController();
  // bool showclinicalExperienceControllerError = false;
  DateTime selectedDate = DateTime.now();
  TextEditingController dateController = TextEditingController();
  bool showdateStepThreeControllerError = false;
  TextEditingController qualifications = TextEditingController();
  bool showQualificationsError = false;
  // step tow

  bool showOtpError = false;
  bool showNameError = false;

  int secondsRemaining = 70;
  Timer? timer;

  File? selectedDoctorImage;
  bool isUploaded = false;
  bool get isImageUploaded => selectedDoctorImage != null && isUploaded;

  final ImagePicker picker = ImagePicker();

  String? selectedAcademicDegree;

  final List<int> passPattern = <int>[0, 1, 2, 3, 4];
  List<int> patterns = <int>[];
  PatternState state = PatternState.normal;
  bool isSelectedDocutmnts = false;

  final List<String> academicDegreeKeys = <String>[
    'bachelora',
    'master',
    'doctorate',
    'consultant',
    'associateProfessor',
    'teacher',
  ];

  @override
  void onInit() {
    super.onInit();
    selectedAcademicDegree = academicDegreeKeys[2];
    getSpecialties();
  }

  List<File?> selectedImages = List<File?>.filled(5, null);

  // List<String> uploadStatusTexts = List<String>.filled(5, 'upload_image'.tr);

  // final List<String?> _internalStatus = List<String?>.filled(5, null);

  // final List<String> imageKeys = <String>[
  //   'NationalId',
  //   'BachelorCerificate',
  //   'ExelenceCertificate',
  //   'MedicalSyndicateId',
  //   'MedicalLicense',
  // ];

  List<String> get uploadStatusTexts => List<String>.generate(5, (int index) {
    if (selectedImages[index] != null) {
      return 'upload_image_success'.tr;
    }
    return 'upload_image'.tr;
  });

  // List<String> get uploadStatusTexts => List<String>.generate(5, (int index) {
  //   final String? status = _internalStatus[index];
  //   switch (status) {
  //     case 'uploaded':
  //       return 'uploaded'.tr;
  //     case 'failed':
  //       return 'failed'.tr;
  //     case 'uploading':
  //       return 'uploading...'.tr;
  //     default:
  //       return 'upload_image'.tr;
  //   }
  // });

  // List<String> get uploadStatusTexts => <String>[
  //   'upload_image'.tr,
  //   'upload_image'.tr,
  //   'upload_image'.tr,
  //   'upload_image'.tr,
  //   'upload_image'.tr,
  // ];

  List<String> uploadStatusIcons = <String>[
    iconUpload,
    iconUpload,
    iconUpload,
    iconUpload,
    iconUpload,
  ];

  Future<void> pickImage() async {
    try {
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        selectedDoctorImage = File(pickedFile.path);
        isUploaded = true;
        Get.snackbar('success_image'.tr, 'image_uploaded_successfully'.tr);
        update();
      } else {
        Get.snackbar('لم يتم تحميل الصورة', 'الرجاء التحقق من الصورة');
        isUploaded = false;
      }
    } on PlatformException catch (e) {
      Get.snackbar('error_accessing_gallery'.tr, 'فشل في الوصول للصور: $e');
      isUploaded = false;
    }
  }

  List<Map<String, dynamic>> get academicDegree => <Map<String, dynamic>>[
    <String, dynamic>{'title': 'bachelora'.tr},
    <String, dynamic>{'title': 'master'.tr},
    <String, dynamic>{'title': 'doctorate'.tr},
    <String, dynamic>{'title': 'consultant'.tr},
    <String, dynamic>{'title': 'associateProfessor'.tr},
    <String, dynamic>{'title': 'teacher'.tr},
  ];

  List<String> listSpecialties = <String>[];
  Future<void> getSpecialties() async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: speciality,
      className: '',
      formatResponse: true,
      withAuth: false
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        isLoading = false;
        // ignore: always_specify_types
        contentSpecialityId = (data as List).map((item) => item['id']).toList();

        listSpecialties = (data)
            // ignore: always_specify_types
            .map<String>((item) => item['specialityName'].toString())
            .toList();

        if (listSpecialties.isNotEmpty) {
          selectedSpeciality = listSpecialties.first;
        }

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

  void selectSpeciality(int index) {
    selectedSpeciality = listSpecialties[index];
    update();
  }

  void minusSelectedSteps() {
    currentStep--;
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

      final String formattedApiDate =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';

      dateController.text = formattedDate;
      apiDate = formattedApiDate;

      update();
    } else {
      consoleLog('❌ Date picker dismissed');
    }
  }

  bool checkOtp() {
    if (!isValidOtpIsValid()) {
      markOtpInvalid();
      return false;
    } else {
      clearOtpError();
      return true;
    }
  }

  void startPattern() {
    if (state == PatternState.error || state == PatternState.success) {
      resetPattern();
    } else {
      state = PatternState.active;
      update();
    }
  }

  void updatePattern(List<int> pattern) {
    inputPattern = pattern;
    update();
  }

  void resetPattern() {
    inputPattern.clear();
    state = PatternState.normal;
    update();
  }

  // create pattern
  bool canGoToStepTwo(List<int> pattern) {
    if (pattern.isEmpty) {
      Get.snackbar(
        'error'.tr,
        'error_pattern'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (tempSavedPattern.isEmpty) {
      // ignore: always_specify_types
      tempSavedPattern = List.from(pattern);
      state = PatternState.success;
      update();
      return true;
    } else {
      // ignore: always_specify_types
      inputPattern = List.from(pattern);
      if (listEquals(inputPattern, tempSavedPattern)) {
        state = PatternState.success;
        update();
        return true;
      } else {
        state = PatternState.error;
        update();
        Get.snackbar(
          'error'.tr,
          'error_pattern'.tr,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }
    }
  }

  // ignore: always_specify_types
  List typeGenerate = <dynamic>[
    <String, Object>{'gender': 'انثى'.tr, 'icon': iconFemale, 'code': false},
    <String, Object>{'gender': 'ذكر'.tr, 'icon': iconMale, 'code': true},
  ];

  void changeTypeGenerate(typeCode) {
    selectedMaleCode = typeCode;
    update();
  }

  // request otp confirm
  Future<void> checkOtpToNextPage() async {
    if (checkOtp()) {
      isLoading = true;
      update();
      final LoginController controller = Get.find<LoginController>();
      if (controller.page == 'signIn') {
        controller.updatePage('update');
        otpController.clear();
        Get.to(() => PatternLock());
        update();
        controller.resetPattern();
      } else if (controller.page == 'signUp') {
        await ApiRequest(
          path: otpConfirm,
          className: '',
          formatResponse: true,
          method: ApiMethods.post,
          body: <String, dynamic>{
            mobile: login.passNumberPhone.trim(),
            otp: otpController.text,
          },
          withAuth: false
        ).request(
          onSuccess: (dynamic data, dynamic response) {
            isLoading = false;
            final String? data = response['data']?.toString();
            final String? nextStep = response['nextStepEnum']?.toString();
            if (nextStep == 'CreatePassword') {
              controller.updatePage('signUp');
              otpController.clear();
              dataPassword = data ?? '';
              Get.to(() => const PatternLock());
              ++currentStep;
            }
            showOtpError = false;
            clearOtpError();
            update();
          },
          // ignore: always_specify_types
          onError: (error) {
            isLoading = false;
            otpController.clear();
            markOtpInvalid();
            showOtpError = true;
            update();
            return null;
          },
        );
      }
    }
  }

  int get selectedDegreeIndex {
    return academicDegreeKeys.indexOf(selectedAcademicDegree!) + 1;
  }

  Future<void> createPass() async {
    isLoading = true;
    update();
    await ApiRequest(
      path: doctorPass,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      body: <String, dynamic>{
        mobile: login.passNumberPhone.trim(),
        password: inputPattern.join(),
        createPasswordToken: dataPassword,
      },
      withAuth: false
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        final String? nextStep = response['nextStepEnum']?.toString();
        if (nextStep == 'CreateDoctorCard' || nextStep == 'CreateProfile') {
          final String? accessToken = response['data']?['accessToken']
              ?.toString();
          final String? refreshToken = response['data']?['refreshToken']
              ?.toString();
          await localStorage.saveToStorage(
            key: storageAccessToken,
            value: accessToken,
          );
          await localStorage.readFromStorage(storageAccessToken);
          await localStorage.saveToStorage(
            key: storageRefreshToken,
            value: refreshToken,
          );
          await localStorage.readFromStorage(storageRefreshToken);
          Get.to(() => const StepOne());

          ++currentStep;
          update();
        }
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        update();
        return null;
      },
    );
    resetPattern();
    update();
  }

  Future<void> addDoctor() async {
    final bool hasError = false;

    showNameError1 = nameController.text.isEmpty;
    showPublicSpecialtiesErrorNumber = publicSpecialties.text.isEmpty;

    update();

    if (hasError || showNameError1 || showPublicSpecialtiesErrorNumber) {
      return;
    }

    final FormData formData = FormData.fromMap(<String, dynamic>{
      keyName: nameController.text.trim(),
      specialty: selectedSpeciality,
      scientificDegree: selectedDegreeIndex,
      price: consultationFee.text,
      followUpPrice: consultationFee1.text,
      specialtyId: contentSpecialityId,
      image: selectedDoctorImage != null
          ? await MultipartFile.fromFile(
              selectedDoctorImage!.path,
              filename: selectedDoctorImage!.path.split('/').last,
            )
          : null,
    });

    isLoading = true;
    update();

    final AuthStorageController authStorageController = AuthStorageController();

    await ApiRequest(
      path: doctor,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      header: <String, dynamic>{
        'Content-Type': 'multipart/form-data',
      },
      body: formData,
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        authStorageController.setDoctorId(response['doctorId']);

        isLoading = false;
        showNameError = false;
        nameController.clear();
        publicSpecialties.clear();
        consultationFee.clear();
        consultationFee1.clear();
        selectedDoctorImage = null;
        update();
        isUploaded = false;
        showNameError = false;
        Get.to(() => const StepTow());
        ++currentStep;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        Get.snackbar(
          'خطأ',
          'حدث خطأ أثناء العملية، حاول مرة أخرى',
          snackPosition: SnackPosition.BOTTOM,
        );
        update();
        return null;
      },
    );
  }

  Future<void> addDoctorProfile() async {
    bool hasError = false;
    final AuthStorageController authStorageController = Get.find();
    if (!isImageUploaded) {
      Get.snackbar(
        'خطأ',
        'الرجاء رفع صورة واحدة على الأقل قبل الإرسال',
        snackPosition: SnackPosition.BOTTOM,
      );
      hasError = true;
    }

    showbriefAboutYouError = briefAboutYouController.text.isEmpty;
    showdateStepThreeControllerError = dateController.text.isEmpty;
    showAddressError = addressController.text.isEmpty;
    showUniversityError = universityController.text.isEmpty;
    showpracticalExperienceError = practicalExperienceController.text.isEmpty;
    showQualificationsError = qualifications.text.isEmpty;

    update();

    if (hasError ||
        showbriefAboutYouError ||
        showdateStepThreeControllerError ||
        showAddressError ||
        showUniversityError ||
        showpracticalExperienceError ||
        showQualificationsError) {
      return;
    }

    final String fileName = selectedDoctorImage!.path.split('/').last;
    final String mimeType =
        lookupMimeType(selectedDoctorImage!.path) ?? 'image/png';

    final FormData formData = FormData.fromMap(<String, dynamic>{
      description: briefAboutYouController.text.trim(),
      address: addressController.text.trim(),
      date: apiDate,
      isMale: selectedMaleCode,
      myExperiences: practicalExperienceController.text.trim(),
      university: universityController.text.trim(),
      myQualifications: qualifications.text.trim(),
      myDoctorId: authStorageController.doctorId,
      image: await MultipartFile.fromFile(
        selectedDoctorImage!.path,
        filename: fileName,
        contentType: MediaType(mimeType.split('/')[0], mimeType.split('/')[1]),
      ),
    });

    isLoading = true;
    update();

    await ApiRequest(
      path: doctorProfile,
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
        Get.toNamed(
          routeDocuments
        );
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;
        Get.snackbar(
          'خطأ',
          'حدث خطأ أثناء العملية، حاول مرة أخرى',
          snackPosition: SnackPosition.BOTTOM,
        );
        update();
        return null;
      },
    );
  }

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

    final Map<String, dynamic> formDataMap = <String, dynamic>{
      myDoctorId: doctorId.toString(),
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

  Future<void> onNextButtonPress() async {
    if (currentStep == 1) {
      checkOtpToNextPage();
    } else if (currentStep == 3) {
      addDoctor();
    } else if (currentStep == 4) {
      addDoctorProfile();
    }
  }

  void restartTimer() {
    timer?.cancel();
    secondsRemaining = 70;
    update();
    startCountdown();
  }

  void startCountdown() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        update();
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    final int minutes = secondsRemaining ~/ 60;
    final int secs = secondsRemaining % 60;
    return '[$minutes:${secs.toString().padLeft(2, '0')}]';
  }

  @override
  void onClose() {
    super.onClose();
    timer?.cancel();
    otpController.dispose();
  }

  void consoleLogOtp() {
    consoleLog('📥 OTP Entered: ${otpController.text}');
  }

  void markOtpInvalid() {
    showOtpError = true;
    update();
  }

  void clearOtpError() {
    showOtpError = false;
    update();
  }

  bool isValidOtpIsValid() {
    return otpController.text.length == 6;
  }
}
