import 'dart:convert';

import '../../general_exports.dart';

class AuthStorageController extends GetxController {
  final LocalStorage localStorage = LocalStorage();
  DateTime? accessTokenExpiration = null;
  String? accessToken = null;
  String? doctorId = null;

  Future<void> setDoctorId(String? val) async {
    doctorId = val;
    await localStorage.saveToStorage(
        key: storageDoctorId,
        value: doctorId
    );
  }
  void fillAccessToken(String accessToken){
    this.accessToken = accessToken;
    accessTokenExpiration = DateTime.now().add(const Duration(minutes: 10));
  }

  int checkAccessToken(){
    if(accessToken != null && accessTokenExpiration != null){
      if(accessTokenExpiration!.isAfter(DateTime.now())) {
        //no problems
        return 1;
      }
      else
      {
        //access token expired
        return 2;
      }
    }
    //no access token found
    return 0;
  }
  Future<String?> getRefreshToken() async {
    return await localStorage.readFromStorage(storageRefreshToken);
  }

  Future<void> saveAuthData(Map<String, dynamic>? data) async {
    final String? accessToken = data?['accessToken']?.toString();
    final String? refreshToken = data?['refreshToken']?.toString();

    // ignore: always_specify_types
    final userDataMap = data?['user'];

    if(accessToken != null)
      {
        fillAccessToken(accessToken);
      }
        if (userDataMap != null) {
          final String userDataJson = jsonEncode(userDataMap);
          final String? doctorId = userDataMap['doctor']['doctorId'].toString();

          await localStorage.saveToStorage(
            key: storageUserData,
            value: userDataJson,
          );

          if(doctorId != null){
            await setDoctorId(doctorId);
          }
        }
        if (refreshToken != null) {
          await localStorage.saveToStorage(
            key: storageRefreshToken,
            value: refreshToken,
          );
        }

  }

  Future<void> clearAuthData() async {
    await localStorage.removeFromStorage(key: storageAccessToken);
    await localStorage.removeFromStorage(key: storageRefreshToken);
    await localStorage.removeFromStorage(key: storageDoctorId);
    accessToken = null;
    accessTokenExpiration = null;
  }
}
