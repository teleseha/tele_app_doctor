// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:pattern_dots/pattern_dots.dart';

import '../../../general_exports.dart';

class LoginController extends GetxController {
  final TextEditingController phoneNumberController = TextEditingController();
  List<int> tempSavedPattern = <int>[];
  String? dialCode;
  String? purePhoneNumber;
  String get phoneNumber => "$dialCode-$purePhoneNumber";


  String page = 'signIn';
  String phoneErrorMessage = '';
  bool showPhoneNumberError = false;
  double linePercentage = 0.0;
  String passNumberPhone = '';
  String? showPage;
  String? showPathMobileRegistered;
  String? fcmToken;

  final List<int> passPattern = <int>[0, 1, 2, 3, 4];
  List<int> inputPattern = <int>[];
  PatternState state = PatternState.normal;
  int attemptId = 0;
  bool showForgetPatter = false;
  LocalStorage localStorage = LocalStorage();
  bool isLoading = false;

  void updatePage(String newResolution) {
    page = newResolution;
    update();
  }

  final List<Map<String, dynamic>> profiles = <Map<String, dynamic>>[
    <String, dynamic>{'id': 1, 'icon': iconUser, 'name': 'name_user'.tr},
    <String, dynamic>{'id': 1, 'icon': iconUser, 'name': 'name_user'.tr},
  ];

  Future<void> handleLogin() async {
    isLoading = true;
    update();

    final String phone = phoneNumber.trim();

    if (showPage == 'forgetPassword') {
      showPathMobileRegistered = forgotPassword;
      update();
    } else {
      showPathMobileRegistered = pathMobileRegistered;
      update();
    }

    await ApiRequest(
      path: showPathMobileRegistered,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      body: <String, dynamic>{mobile: phone},
      withAuth: false
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        final String? nextStep = response['nextStepEnum']?.toString();
        if (nextStep == 'Login') {
          linePercentage = 0.6;
          page = 'signIn';
          Get.to(() => PatternLock());
          update();
        } else if (nextStep == 'CreatePassword') {
          linePercentage = 0.6;
          page = 'signUp';
          Get.to(() => PatternLock());
          update();
        } else if (nextStep == 'OtpConfirm') {
          updatePage('signUp');
          Get.to(() => CustomOtp());
        }else if(nextStep == 'CreateProfile'){
          Get.to(() => StepOne());
        }else if(nextStep == 'CreateDoctorProfile'){
          Get.to(()=>StepTow());
        }


        isLoading = false;
        showPhoneNumberError = false;
        passNumberPhone = phone;
        phoneNumberController.clear();
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoading = false;

        phone.isEmpty
            ? phoneErrorMessage = 'is_emit_vaild'.tr
            : !phone.startsWith('+')
            ? phoneErrorMessage = 'is_emit_vaild_number_plus'.tr
            : !RegExp(r'^\+\d{1,4}-\d{6,10}$').hasMatch(phone)
            ? phoneErrorMessage = 'is_emit_vaild_check_number'.tr
            : error is DioException && error.response?.statusCode == 404
            ? phoneErrorMessage = 'is_emit_vaild_number_emit'.tr
            : phoneErrorMessage = 'is_vaild_error'.tr;

        showPhoneNumberError = true;
        update();
        return null;
      },
    );
  }

  void resetPattern() {
    inputPattern.clear();
    state = PatternState.normal;
    update();
  }

  void updatePattern(List<int> pattern) {
    inputPattern = pattern;
    update();
  }

  bool isLoginRequestValid(List<Map<String, dynamic>> loginData) {
    if (loginData.isEmpty) {
      return false;
    }

    final Map<String, dynamic> data = loginData.first;
    final String? mobile = data['mobile'];
    final String? password = data['password'];
    if (mobile == null || mobile.trim().isEmpty) {
      return false;
    }
    if (password == null || password.trim().isEmpty) {
      return false;
    }
    if (mobile.length < 7 || mobile.length > 11) {
      return false;
    }
    if (password.length < 4) {
      return false;
    }
    return true;
  }

  // Future<String?> getFcmToken() async {
  //   try {
  //     final String? token = await FirebaseMessaging.instance.getToken();
  //     debugPrint('FCM token: $token');
  //     return token;
  //   } on FirebaseException catch (e, s) {
  //     debugPrint('FirebaseException while getting FCM token: $e\n$s');
  //     return null;
  //   } catch (e, s) {
  //     debugPrint('Unknown error while getting FCM token: $e\n$s');
  //     return null;
  //   }
  // }

  // Future<void> fetchAndStoreFcmToken() async {
  //   fcmToken = await getFcmToken();
  //   update();
  // }

  Future<void> validatePattern() async {
    isLoading = true;
    update();
    // final String? token = fcmToken ?? await getFcmToken();

    await ApiRequest(
      path: login,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,

      body: <String, dynamic>{
        mobile: passNumberPhone,
        password: inputPattern.join(),
        // if (token != null) 'fcm_token': token,
      },
        withAuth: false
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoading = false;
        final String? nextStep = response['nextStepEnum']?.toString();
        final AuthStorageController authStorage = Get.find();
        await authStorage.saveAuthData(response['data']);

        if (nextStep == 'CreateProfile') {
          final StartStepsController stepsController = Get.find();
          stepsController.currentStep = 3;
          Get.to(() => const StepOne());
          update();
        }
        else if(nextStep == 'CreateDoctorProfile' )
        {
          final StartStepsController stepsController = Get.find();
          stepsController.currentStep = 4;
          Get.to(() => const StepTow());
          update();
        }
        else if(nextStep == 'CreateDoctorCertificates'){
         Get.to(()=> Documents()) ;
         update();
        }
        else if(nextStep == 'CreateDoctorSchedules'){
          Get.to(()=> const Appointments()) ;
          update();
        }
        else if (nextStep == 'OpenHome') {
          Get.toNamed(routeHome);
          update();
        }
        showForgetPatter = false;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        state = PatternState.error;
        isLoading = false;
        showForgetPatter = true;
        update();
        return null;
      },
    );
  }

  // create verification for existingUser about user
  void createVerificationForExistingUser() {
    if (page == 'update') {
      if (inputPattern.isNotEmpty) {
        tempSavedPattern = <int>[...inputPattern];
        resetPattern();
        updatePage('verifyPattern');
        state = PatternState.success;
        update();
      }
    } else if (page == 'verifyPattern') {
      if (listEquals(tempSavedPattern, inputPattern)) {
        state = PatternState.success;
        update();

        page = 'signIn';
        resetPattern();
      } else {
        state = PatternState.error;
        update();
        updatePage('update');
      }
    }
  }

  void startPattern() {
    inputPattern.clear();
    state = PatternState.normal;
    update();

    // ignore: always_specify_types
    Future.delayed(const Duration(milliseconds: 50), () {
      state = PatternState.active;
      update();
    });
  }
}
