import '../../general_exports.dart';

class BottomNavController extends GetxController {
  RxInt selectedIndexBottomNav = 2.obs;

  List<String> get labels => <String>[
    'personal_page'.tr,
    'my_mettings'.tr,
    'home'.tr,
    'doctors'.tr,
    'settings'.tr,
  ];

  final List<Widget> pages = <Widget>[
    const Mypage(),
    const HomePageContent(),
    const HomePageContent(),
    const HomePageContent(),
    const Settings(),
  ];

  // ignore: always_specify_types
  final List icons = <dynamic>[
    iconPersonal,
    iconUsersNavbar,
    iconHome,
    iconDoctors,
    iconSettings,
  ];

  void changeIndex(int index) {
    selectedIndexBottomNav.value = index;
    final ChangeParamContentAndNextPage changeParam = Get.find();
    index == 2
        ? changeParam.changeComponent('HomePage')
        : index == 1
        ? changeParam.changeComponent('mySessions')
        : index == 3
        ? changeParam.changeComponent('Doctors')
        // ignore: unnecessary_statements
        : '';
    changeParam.update();
    update();
  }
}
