import '../general_exports.dart';

class ChangeParamContentAndNextPage extends GetxController {
  String goToComponentHeader = 'HomePage';
  RxString knowNextPage = ''.obs;
  // ignore: always_specify_types
  RxMap selectedReception = <dynamic, dynamic>{}.obs;
  int selectedCaseIndex = 0;

  void changeSelectedCaseIndex(int newIndex) {
    selectedCaseIndex = newIndex;
    update();
  }

  void changeComponent(String newComponent) {
    goToComponentHeader = newComponent;
    update();
  }
}
