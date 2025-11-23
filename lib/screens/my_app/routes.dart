// ignore_for_file: always_specify_types

import '../../general_exports.dart';

List<GetPage<dynamic>> appRoutes = <GetPage<dynamic>>[
  GetPage<Login>(name: routeLogin, page: () => Login()),
  GetPage<FingerPrint>(name: routeFingerPrint, page: () => const FingerPrint()),
  GetPage<Profiles>(name: routeProfiles, page: () => const Profiles()),
  GetPage<StepOne>(name:routeCreateDoctor, page: ()=>const StepOne()),
  GetPage<CreateAccountSuccess>(
    name: routeSuccess,
    page: () => CreateAccountSuccess(),
  ),
  GetPage<Documents>(name: routeDocuments, page: () => Documents()),
  GetPage<Appointments>(
    name: routeAppointments,
    page: () => const Appointments(),
  ),
  GetPage<MainScreen>(name: routeHome, page: () => MainScreen()),
  GetPage<VideoCall>(name: routeVideoCall, page: () => VideoCall()),
  GetPage<Security>(name: routeSecurity, page: () => const Security()),
  GetPage<TechnicalSupport>(name: routeTechnicalSupport, page: () => const TechnicalSupport()),
];
