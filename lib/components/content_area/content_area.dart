import '../../general_exports.dart';

class ContentArea extends StatelessWidget {
  const ContentArea({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChangeParamContentAndNextPage>(
      init: ChangeParamContentAndNextPage(),
      builder: (ChangeParamContentAndNextPage controller) {
        return Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal:
                  controller.goToComponentHeader == 'ProfileDoctor' ||
                      controller.goToComponentHeader == 'drSchedule'
                  ? DEVICE_WIDTH * 0
                  : DEVICE_WIDTH * 0.045,
              vertical: controller.goToComponentHeader != 'Subspecialty'
                  ? DEVICE_HEIGHT * 0.028
                  : DEVICE_HEIGHT * 0.045,
            ),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(topRight: Radius.circular(40)),
              color: Color(AppColors.colorBackgroundScreen),
            ),
            width: DEVICE_WIDTH,
            child: controller.goToComponentHeader == 'HomePage'
                ? ContentHome()
                : controller.goToComponentHeader == 'reception'
                ? Reception()
                : controller.goToComponentHeader == 'symptoms'
                ? const Symptoms()
                : controller.goToComponentHeader == 'specialization'
                ? Specialization()
                : controller.goToComponentHeader == 'mySessions'
                ? MySessions(scheduleIndex: controller.selectedCaseIndex)
                : controller.goToComponentHeader == 'Doctors'
                ? ContentDoctors()
                : controller.goToComponentHeader == 'Prescription'
                ? Prescription()
                : controller.goToComponentHeader == 'rays'
                ? Rays()
                : controller.goToComponentHeader == 'analays'
                ? const Analays()
                : controller.goToComponentHeader == 'ProfileDoctor'
                ? const ContentProfileDoctor()
                : const SizedBox(),
          ),
        );
      },
    );
  }
}
