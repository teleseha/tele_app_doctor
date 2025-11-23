import '../../general_exports.dart';

class MyAppController extends GetxController {
  dynamic userData;
  LocalStorage localStorage = LocalStorage();
  String? versionName;
  String? buildNumber;
  String? refreshToken;
  bool isInternetConnect = true;
  bool shouldShowNoInternetDialog = true;
  String? myNextStep;

  final StartStepsController stepController = Get.find();

  @override
  void onInit() {
    super.onInit();
    futureRefreshLogin();
  }

  Future<void> futureRefreshLogin() async {
    refreshToken = await localStorage.readFromStorage(storageRefreshToken);
    await ApiRequest(
      path: refreshLogin,
      className: '',
      formatResponse: true,
      method: ApiMethods.post,
      body: <String, dynamic>{myRefreshToken: refreshToken},
      withAuth: false
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        final String? nextStep = response['nextStepEnum']?.toString();
        final AuthStorageController authStorage = Get.find();
        await authStorage.saveAuthData(response['data']);
        myNextStep = response['nextStepEnum']?.toString();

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
      },
      // ignore: always_specify_types
      onError: (error) {
        localStorage.removeFromStorage(key: storageAccessToken).then((_) {
          localStorage.removeFromStorage(key: storageRefreshToken).then((_) {
            Get.toNamed(routeFingerPrint);
          });
        });
        return null;
      },
    );
  }

  void onSignOut() {
    userData = null;
    update();
  }

  void onUserAuthenticated(dynamic userDataValue) {
    userData = userDataValue;
    update();
  }
}
