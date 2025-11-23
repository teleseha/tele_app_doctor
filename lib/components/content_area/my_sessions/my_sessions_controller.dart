import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import '../../../general_exports.dart';

class MySessionsController extends GetxController {
  // ignore: always_specify_types
  Map? selectedDoctor;

  RxList<Map<String, dynamic>> availableTimes = <Map<String, dynamic>>[].obs;
  RxList<String> heHasExperienceIn = <String>[].obs;
  RxList<String> clinicalExperience = <String>[].obs;

  String selectedMonthName = DateFormat(
    'MMMM yyyy',
    'ar',
  ).format(DateTime.now());

  bool selectedGeneralOrSpecializedMajor = true;

  int isSelected = 0;

  bool isLoadingPonement = false;
  bool isLoading = false;
  LocalStorage localStorage = LocalStorage();
  String? accessToken;

  // RxList<WeekDay> weekDays = <WeekDay>[].obs;
  String currentDay = '';
  int? selectedDayIndex;
  String savedDateWithDay = '';

  String? selectedTime;

  List<WeekDay> weekDays = <WeekDay>[];
  DateTime selectedDate = DateTime.now();

  TextEditingController yourCommentOnTheSession = TextEditingController();

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      selectedDate = picked;
      selectedMonthName = DateFormat('MMMM yyyy', 'ar').format(picked);
      // generateWeekDays();
      update();
    } else {
      consoleLog('❌ Date picker dismissed');
    }
    update();
  }

  // ignore: always_specify_types
  Future<void> saveDateWithDay(appointmentId, newAppointment) async {
    // final DateTime currentDate = selectedDate;
    // final String dayName = DateFormat('EEEE', 'ar').format(currentDate);
    // final String formattedDate = DateFormat(
    //   'dd MMMM yyyy',
    //   'ar',
    // ).format(currentDate);

    // savedDateWithDay = '$dayName, $formattedDate';
    // update();
    isLoadingPonement = true;
    update();

    accessToken = await localStorage.readFromStorage(storageAccessToken);

    await ApiRequest(
      path: '$putAppointment/$appointmentId/$newAppointment',
      className: '',
      formatResponse: true,
      method: ApiMethods.put,
      header: <String, dynamic>{'Authorization': 'Bearer $accessToken'},
    ).request(
      onSuccess: (dynamic data, dynamic response) {
        isLoadingPonement = false;
        update();
        Fluttertoast.showToast(
          msg: 'success_ponement'.tr,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      },
      // ignore: always_specify_types
      onError: (error) {
        isLoadingPonement = false;
        update();
        return null;
      },
    );
  }

  @override
  void onInit() {
    super.onInit();
    generateWeekDays();
    final DateTime currentDate = DateTime.now();
    selectedDayIndex = currentDate.weekday - 3;
    update();
  }

  void generateWeekDays() {
    final List<String> days = <String>[
      'الأحد',
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
    ];

    final DateTime currentDate = selectedDate;
    final int currentDayIndex = currentDate.weekday - 3;

    currentDay = days[currentDayIndex];

    weekDays.clear();
    for (int i = 0; i < 7; i++) {
      final DateTime dayDate = currentDate.add(Duration(days: i));
      final String dayName = DateFormat('EEEE', 'ar').format(dayDate);
      final bool isAvailable = dayDate.isAfter(
        DateTime.now().subtract(const Duration(days: 1)),
      );
      final int dayOfMonth = dayDate.day;
      weekDays.add(
        WeekDay(dayName: dayName, isAvailable: isAvailable, date: dayOfMonth),
      );
    }
  }

  void selectDay(int index) {
    selectedDayIndex = index;

    final DateTime currentDate = selectedDate;

    final DateTime newSelectedDate = currentDate
        .subtract(Duration(days: currentDate.weekday - 3))
        .add(Duration(days: index));

    selectedDate = newSelectedDate;
    selectedMonthName = DateFormat('MMMM yyyy', 'ar').format(selectedDate);
    update();
  }

  void selectedDoctorFunction() {
    availableTimes.value = List<Map<String, dynamic>>.from(
      selectedDoctor?['available_times'] ?? <dynamic>[],
    );
  }

  // ignore: always_specify_types
  List condition = <dynamic>[
    <String, Object>{
      'available_times': <Map<String, List<Object>>>[
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 6:00 مساءً'},
            <String, String>{'time': '2:00 - 3:00 مساءً'},
            <String, String>{'time': '3:00 - 7:00 مساءً'},
            <String, String>{'time': '5:00 - 4:00 مساءً'},
            <String, String>{'time': '6:00 - 1:00 مساءً'},
            <String, String>{'time': '2:00 - 4:00 مساءً'},
            <String, String>{'time': '1:00 - 8:00 مساءً'},
            <String, String>{'time': '1:00 - 3:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 4:00 مساءً'},
          ],
        },
      ],
    },
    <String, Object>{
      'available_times': <Map<String, List<Object>>>[
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 6:00 مساءً'},
            <String, String>{'time': '2:00 - 3:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['الاحد'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 6:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 4:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين', 'الخميس', 'الاربعاء', 'الجمعة'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 4:00 مساءً'},
          ],
        },
      ],
    },
    <String, Object>{
      'available_times': <Map<String, List<Object>>>[
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 6:00 مساءً'},
            <String, String>{'time': '2:00 - 3:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['الاحد'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 6:00 مساءً'},
          ],
        },
        <String, List<Object>>{
          'days': <String>['السبت', 'الإثنين'],
          'times': <Map<String, String>>[
            <String, String>{'time': '1:00 - 4:00 مساءً'},
          ],
        },
      ],
      'practicalExperienceIn': <String>[
        'list_experience_in_1'.tr,
        'list_experience_in_2'.tr,
        'list_experience_in_3'.tr,
        'list_experience_in_4'.tr,
      ],
      'clinicalExperience': <String>[
        'clinical_experience_deception'.tr,
        'clinical_experience_deception'.tr,
      ],
    },
  ];
  void selectConditionByCase(Map<String, dynamic> caseData) {
    final int? conditionId = caseData['conditionId'] as int?;
    if (conditionId != null && conditionId < condition.length) {
      selectedDoctor = condition[conditionId];
      selectedDoctorFunction();
    } else {
      selectedDoctor = null;
    }
    update();
  }
}
