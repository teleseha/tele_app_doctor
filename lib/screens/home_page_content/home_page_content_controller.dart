import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import '../../general_exports.dart';

class HomePageContentController extends GetxController {
  String nameUserData = '';
  int nextReservation = 3;
  int selectedSpecialtyIndex = 0;
  int selectedIndex = 2;
  String selectedacademicDegree = 'Consultant';
  int? selectedAppointmentsAvailable = 1;
  final ScrollController scrollController = ScrollController();
  RxBool isDrawerOpen = false.obs;
  RxDouble currentSliderValue = 100.0.obs;
  bool isLoading = false;
  RxMap<int, bool> isLoadingMap = <int, bool>{}.obs;
  bool isLoadingRemove = false;
  String? accessToken;
  bool? isShowPage = true;
  bool checkReservations = true;
  int? weekAppointmentsCount;
  int? toDayAppointmentsCount;
  int? finishedAppointments;
  int? followUpsCount;
  int? myCheckUpId;

  LocalStorage localStorage = LocalStorage();

  final ChangeParamContentAndNextPage change = Get.find();
  final AuthStorageController authStorageController = Get.find();

  @override
  void onInit() {
    super.onInit();
    // specialityRequest();
    _homeRequest();
    // _listTodayRequest();
  }

  Future<void> _homeRequest() async {
    try {
      isLoading = true;
      update();

      accessToken = await localStorage.readFromStorage(storageAccessToken);

      // final String? userDataJson = await localStorage.readFromStorage(
      //   storageDoctorId,
      // );

      // if (userDataJson == null) {
      //   isLoading = false;
      //   update();
      //   Get.toNamed(routeLogin);
      //   return;
      // }

      // final Map<String, dynamic> userData = jsonDecode(userDataJson);

      // final Map<String, dynamic>? doctor = userData['doctor'];

      // if (doctor != null) {
      // nameUserData = doctor['name'] ?? '';

      final ApiRequest api = ApiRequest(
        path: '$home/${authStorageController.doctorId}',
        // path: '$home/${doctor['doctorId']}',
        className: '',
        formatResponse: true,
      );

      await api.request(
        onSuccess: (dynamic data, dynamic response) async {
          weekAppointmentsCount = response['weekAppointmentsCount'] ?? 0;
          toDayAppointmentsCount = response['toDayAppointmentsCount'] ?? 0;
          finishedAppointments = response['finishedAppointments'] ?? 0;
          followUpsCount = response['followUpsCount'] ?? 0;
          update();
        },
      );
      // } else {
      //   nameUserData = '';
      // }
    } catch (e) {
      consoleLog('Exception in _homeRequest: $e');
    } finally {
      isLoading = false;
      update();
    }
  }

  // ignore: always_specify_types
  List get todaySchedule => <dynamic>[
    /*<String, Object>{
      'title': 'today_schedule'.tr,
      'icon': iconUsers,
      'startDays': 'start_your_day'.tr,
      'textBtn': 'going'.tr,
    },*/
    <String, Object>{
      'title': 'today_schedule'.tr,
      'number_cases': ?toDayAppointmentsCount,
      'icon': iconUsers,
      'startDays': 'start_your_day'.tr,
      'textBtn': 'going'.tr,
    },
    <String, Object>{
      'title': 'week_schedule'.tr,
      'number_cases': ?weekAppointmentsCount,
      'icon': iconUsers,
      'startDays': 'start_your_day'.tr,
      'textBtn': 'going'.tr,
    },
    <String, Object>{
      'title': 'expired_appointments'.tr,
      'number_cases': ?followUpsCount,
      'text': 'number_of_completed_sessions'.tr,
      'icon': iconCheck,
      'startDays': 'start_your_day'.tr,
      'textBtn': 'details'.tr,
    },
    <String, Object>{
      'title': 'my_appointments'.tr,
      'icon': iconUsers,
      'number_cases': ?finishedAppointments,
      'startDays': 'start_your_day'.tr,
      'textBtn': 'going'.tr,
    },
  ];

  // ignore: always_specify_types
  List subSpecialties = <dynamic>[];
  // ignore: always_specify_types
  Future<void> _subSpecialityRequest(id) async {
    isLoading = true;
    update();
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    try {
      await ApiRequest(
        path: '$subSpeciality/$id',
        className: '',
        formatResponse: true,
      ).request(
        onSuccess: (dynamic data, dynamic response) async {
          if (response is List) {
            subSpecialties = response;
            isShowPage = true;
          } else {
            subSpecialties = <dynamic>[];
            isShowPage = false;
          }
          update();
        },
        onError: (error) {
          subSpecialties = <dynamic>[];
          isShowPage = false;
          update();
          return null;
        },
      );
    } catch (e) {
      subSpecialties = <dynamic>[];
      isShowPage = false;
      update();
    }

    isLoading = false;
    update();
  }

  // ignore: always_specify_types
  List listToday = <dynamic>[];
  Future<void> listTodayRequest() async {
    isLoading = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? userDataJson = await localStorage.readFromStorage(
      storageDoctorId,
    );
    if (userDataJson == null) {
      isLoading = false;
      update();
      return;
    }

    final Map<String, dynamic> userData = jsonDecode(userDataJson);
    final Map<String, dynamic>? doctor = userData['doctor'];
    if (doctor == null) {
      isLoading = false;
      update();
      return;
    }

    final int doctorId = doctor['doctorId'];

    await ApiRequest(
      path: '$today/${authStorageController.doctorId}',
      className: '',
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        isLoading = false;
        listToday = response ?? <dynamic>[];
        update();
      },
      onError: (error) {
        isLoading = false;
        update();
        return null;
      },
    );
  }

  // ignore: always_specify_types
  List listThisWeek = <dynamic>[];
  Future<void> thisWeek() async {
    isLoading = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    final String? userDataJson = await localStorage.readFromStorage(
      storageDoctorId,
    );
    if (userDataJson == null) {
      isLoading = false;
      update();
      return;
    }

    final Map<String, dynamic> userData = jsonDecode(userDataJson);
    final Map<String, dynamic>? doctor = userData['doctor'];
    if (doctor == null) {
      isLoading = false;
      update();
      return;
    }

    final int doctorId = doctor['doctorId'];

    await ApiRequest(
      path: '$pathThisWeek/${authStorageController.doctorId}',
      className: '',
      formatResponse: true,
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        listToday = response ?? <dynamic>[];
        isLoading = false;
        update();
      },
      // ignore: always_specify_types
      onError: (error) {
        // specialties = 'not_found_medical_profile_section'.tr;
        update();
        isLoading = false;
        return null;
      },
    );
    isLoading = false;
    update();
  }

  Future<void> openContentDoctorsAboutSelected(int index) async {
    final ChangeParamContentAndNextPage changeParam = Get.find();
    final BottomNavController homeBottomController = Get.find();
    await _subSpecialityRequest(index);

    if (isShowPage == true) {
      changeParam.goToComponentHeader = 'Subspecialty';
      change.knowNextPage.value = '';
      // showText = 'doctors'.tr;
      change.update();
      changeParam.update();
      update();
    } else {
      change.knowNextPage.value =
          'comping from subSpiecilaties going to profile doctor';
      Get.put(DoctorsController(), permanent: true);
      final DoctorsController doctor = Get.find();
      doctor.doctorsRequest(index);
      // showText = 'general_specialty_doctors'.tr;
      homeBottomController.selectedIndexBottomNav.value = 3;
      changeParam.goToComponentHeader = 'Doctors';
      selectedSpecialtyIndex = index;
      homeBottomController.update();
      change.update();
      update();
    }
  }

  // ignore: always_specify_types
  Future<void> open(int? appointmentId) async {
    if (appointmentId == null) {
      return;
    }

    isLoadingMap[appointmentId] = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: '$openPath/$appointmentId',
      method: ApiMethods.post,
      className: '',
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoadingMap[appointmentId] = false;
        update();
        if (data is Map<String, dynamic>) {
          myCheckUpId = data['checkUpId'];
          final List<dynamic>? chatMessagesApi = data['chatMessages'];
          final String providerToken = data['providerToken'].toString();
          final String channelName = data['channelName'].toString();
          int? lastMessageId;
          if (chatMessagesApi != null && chatMessagesApi.isNotEmpty) {
            final dynamic lastMsg = chatMessagesApi.last;
            if (lastMsg is Map<String, dynamic>) {
              lastMessageId = lastMsg['messageId'] as int?;
            }
          }
          // Get.put(
            // VideoCallController(isAppointmentId: appointmentId),
            // permanent: false,
          // );
          // final VideoCallController videoCall = Get.find();
          // videoCall.token = providerToken;
          // videoCall.channel = channelName;
          // videoCall.update();
          // videoCall.joinAsFirstUser();
          // chatMessages(chatMessagesApi, lastMessageId);
        }
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoadingMap[appointmentId] = false;
        update();
        return null;
      },
    );
  }

  // ignore: always_specify_types
  Future<void> chatMessages(
    dynamic chatMessagesApi,
    int? messageId,
  ) async {
    accessToken = await localStorage.readFromStorage(storageAccessToken);

    if (chatMessagesApi == null) {
      await ApiRequest(
        path: '$pathChatMessage/$myCheckUpId',
        method: ApiMethods.post,
        className: '',
      ).request(
        onSuccess: (dynamic data, dynamic response) async {},
        // ignore: always_specify_types
        onError: (error) {
          return null;
        },
      );
    } else {
      await ApiRequest(
        path: '$pathChatMessage/$myCheckUpId?From=$messageId',
        method: ApiMethods.post,
        className: '',
      ).request(
        onSuccess: (dynamic data, dynamic response) async {},
        // ignore: always_specify_types
        onError: (error) {
          return null;
        },
      );
    }
  }

  // ignore: always_specify_types
  Future<void> myConfirm(int? appointmentId) async {
    if (appointmentId == null) {
      return;
    }

    isLoadingMap[appointmentId] = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: '$confirm/$appointmentId',
      method: ApiMethods.post,
      className: '',
    ).request(
      onSuccess: (dynamic data, dynamic response) async {
        isLoadingMap[appointmentId] = false;
        update();
        Fluttertoast.showToast(
          msg: 'success_save'.tr,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        open(appointmentId);
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoadingMap[appointmentId] = false;
        update();
        return null;
      },
    );
  }

  // ignore: always_specify_types
  Future<void> removeTime(BuildContext context, int id, String text) async {
    isLoadingRemove = true;
    update();

    try {
      await ApiRequest(
        path: '$deleteTime/$id',
        className: '',
        formatResponse: true,
        method: ApiMethods.post,
        header: <String, dynamic>{
          'Content-Type': 'multipart/form-data',
        },
      ).request(
        onSuccess: (data, response) {
          showSuccessDialog(this, context, title: 'success_remove'.tr, id: id);
          update();
        },
      );
    } finally {
      isLoadingRemove = false;
      update();
    }
  }

  final List<Map<String, dynamic>> academicDegree = <Map<String, dynamic>>[
    <String, dynamic>{'key': 'Bachelora', 'title': 'bachelora'.tr},
    <String, dynamic>{'key': 'Master', 'title': 'master'.tr},
    <String, dynamic>{'key': 'Doctorate', 'title': 'doctorate'.tr},
    <String, dynamic>{'key': 'Consultant', 'title': 'consultant'.tr},
    <String, dynamic>{
      'key': 'AssociateProfessor',
      'title': 'associateProfessor'.tr,
    },
    <String, dynamic>{'key': 'Professor', 'title': 'professor'.tr},
  ];

  final List<Map<String, dynamic>> appointmentsAvailable =
      <Map<String, dynamic>>[
        <String, dynamic>{'key': 'today', 'title': 'today'.tr},
        <String, dynamic>{'key': 'tomorrow', 'title': 'tomorrow'.tr},
        <String, dynamic>{'key': 'thisWeek', 'title': 'this_week'.tr},
      ];
  Map<String, bool> expandedDays = <String, bool>{};
}
