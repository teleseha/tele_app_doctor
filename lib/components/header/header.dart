import '../../general_exports.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChangeParamContentAndNextPage>(
      builder: (ChangeParamContentAndNextPage controller) {
        return controller.goToComponentHeader == 'HomePage'
            ? HomeStatusBar()
            : controller.goToComponentHeader == 'Doctors'
            ? DoctorsStatusBar()
            : controller.goToComponentHeader == 'ProfileDoctor'
            ? const ProfileDoctorStatusBar()
            : const OtherHeader();
      },
    );
  }
}
