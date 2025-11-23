const String basePath = 'authentication';
const String doctorPath = 'doctor';
const String appotntmentPath = 'appointment';
const String meetingPath = 'meeting';
const String doctorApp = 'doctor-app';

// ******************** authentication ********************
const String pathMobileRegistered =
    '$basePath/$doctorPath/is-mobile-registered';
const String forgotPassword = '$basePath/$doctorPath/forgot-password';
const String login = '$basePath/$doctorPath/login';
const String refreshLogin = '$basePath/refresh-login';
const String otpConfirm = '$basePath/$doctorPath/otp-confirm';
const String doctorPass = '$basePath/$doctorPath/create-password';

// ********************  ********************
const String speciality = 'speciality';
const String publicDoctor = 'doctor';
const String publicDoctorProfile = 'doctor-profile';
const String home = 'home';

// ******************** doctor-app ********************
const String doctor = '$doctorApp/doctor';
const String doctorProfile = '$doctorApp/doctor-profile';
const String myDoctorCertificate = '$doctorApp/doctor-certificate';
const String doctorsession = '$doctorApp/session';
const String doctorsessionEditable = '$doctorApp/session/editable';
const String doctorSchedule = '$doctorApp/doctor-schedule';
const String subSpeciality = 'sub-speciality/for';
const String drug = '$doctorApp/drug';
const String prescription = '$doctorApp/prescription';
const String myRadiologicalExamination = '$doctorApp/radiological-examination';
const String myRadiologicalExaminationRequest = '$doctorApp/radiological-examination-request';
const String labAnalysis = '$doctorApp/lab-analysis';
const String pathChatMessage = 'chat-message';
const String pathChatMessageFiles = 'chat-message/upload-media';

// ******************** appointment ********************
const String putAppointment = '$doctorApp/$appotntmentPath';
const String today = '$doctorApp/$appotntmentPath/today';
const String pathThisWeek = '$doctorApp/$appotntmentPath/this-week';
const String confirm = '$doctorApp/$appotntmentPath/confirm';
const String openPath = '$doctorApp/$appotntmentPath/open';
const String closePath = '$doctorApp/$appotntmentPath/close';
const String deleteTime = '$doctorApp/$appotntmentPath/cancel';
