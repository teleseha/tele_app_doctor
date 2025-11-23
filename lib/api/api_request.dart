import 'package:dio/dio.dart';

import '../general_exports.dart';

class ApiRequest {
  ApiRequest({
    required this.className,
    this.path,
    this.fullUrl,
    this.method = ApiMethods.get,
    this.header,
    this.body,
    this.queryParameters,
    this.formatResponse = false,
    this.withLoading = false,
    this.shouldRemoveBidderIdFromDefaultQuery = false,
    this.shouldShowMessage = true,
    this.shouldShowRequestDetails = true,
    this.withAuth = true
  });

  final MyAppController myAppController = Get.find<MyAppController>();
  final String? path;
  final String? fullUrl;
  final ApiMethods method;
  final String? className;
  final Map<String, dynamic>? header;
  final bool withLoading;
  final bool formatResponse;
  final bool shouldShowMessage;
  final bool shouldShowRequestDetails;
  final bool shouldRemoveBidderIdFromDefaultQuery;
  final dynamic body;
  final dynamic queryParameters;
  dynamic response;
  final bool withAuth;
  // String authorization() => myAppController.userData != null
  //     ? 'Bearer ${myAppController.userData[keyToken]}'
  //     : '';

  Future<Dio> _dio() async {
    final Map<String, dynamic> defaultQueryParams =
        await getDefaultQueryParams();
    if (shouldRemoveBidderIdFromDefaultQuery) {
      defaultQueryParams.remove(keyName);
    }
    return Dio(
      BaseOptions(
        headers: <String, dynamic>{
          'Authorization': authorization(),
          'Content-Type': 'application/json',
          'Accept': '*/*',
          //  'sharedKey': sharedKey,
          ...(header ?? <String, dynamic>{}),
        },
        queryParameters: <String, dynamic>{
          ...defaultQueryParams,
          ...queryParameters ?? <String, dynamic>{},
        },
      ),
    );
  }

  String? authorization(){
    final AuthStorageController storageController = Get.find();
    final String? accessToken = storageController.accessToken;
    return accessToken == null ? null : 'Bearer $accessToken';
  }

  Future<void> request({
    Function()? beforeSend,
    Function(dynamic data, dynamic response)? onSuccess,
    Function(dynamic data, dynamic response, dynamic header)?
    // onSuccessWithHeader,
    Function(dynamic error)?
    onError,
  }) async {
    // start request time
    final Dio dio = await _dio();

    try {
      if (withLoading) {
        startLoading();
      }

      /*if(withAuth){
        AuthStorageController authStorage = Get.find();
        int accessTokenCheck = authStorage.checkAccessToken();
        switch(accessTokenCheck){
          case 0 :
            {
              Get.to(() => Login());
              break;
            }
          case 2 :
            {
              String? refreshToken = await authStorage.getRefreshToken();
              if(refreshToken != null)
              {
                try{
                  response = await dio.post((baseUrl + refreshLogin), data: <String, dynamic>{'refreshToken' : refreshToken});
                  if(response.status == 200)
                  {
                    authStorage.fillAccessToken(response.data?['accessToken']);
                  }
                  else {
                    Get.to(() => Login());
                  }
                  break;
                }catch(error){
                  Get.to(() => Login());
                  break;
                }
              }
              else
              {
                Get.to(() => Login());
                break;
              }
            }
          default: break;
        }
      }
*/
      switch (method) {
        case ApiMethods.get:
          response = await dio.get(fullUrl ?? (baseUrl + path!));
          break;
        case ApiMethods.post:
          response = await dio.post(fullUrl ?? (baseUrl + path!), data: body);
          break;
        case ApiMethods.put:
          response = await dio.put(fullUrl ?? (baseUrl + path!), data: body);
          break;
        case ApiMethods.delete:
          response = await dio.delete(fullUrl ?? (baseUrl + path!), data: body);
          break;
        case ApiMethods.patch:
          response = await dio.patch(
            fullUrl ?? (baseUrl + path!),
            data: body,
            queryParameters: queryParameters,
          );
          break;
      }
      // print response data in console
      if (shouldShowRequestDetails) {
        showRequestDetails(
          method: method.toString(),
          path: path,
          fullUrl: fullUrl,
          formatResponse: formatResponse,
          className: className,
          body: body.toString(),
          headers: dio.options.headers,
          queryParameters: dio.options.queryParameters.toString(),
          response: response.data,
        );
      }

      if (withLoading) {
        dismissLoading();
      }

      if (onSuccess != null) {
        onSuccess(response.data, response.data);
      }
      // if (onSuccessWithHeader != null) {
      //   onSuccessWithHeader(response.data, response.data, response.headers.map);
      // }
    }
    on Exception catch (error) {
      if (error is DioException) {
        final bool? expired = error.response?.headers['token-expired'] as bool?;
        if(expired != null){
          if(expired == true){
            final AuthStorageController authStorage = Get.find();
            try {
              final String? refreshToken = await authStorage.getRefreshToken();
              response = await dio.post((baseUrl + refreshLogin),
                  data: <String, dynamic>{'refreshToken': refreshToken});
              if (response.status == 200) {
                authStorage.fillAccessToken(response.data?['accessToken']);
                await request(beforeSend: beforeSend,
                    onSuccess: onSuccess,
                    onError: onError);
              }
              else {
                authStorage.clearAuthData();
                Get.to(() => Login());
              }
            }catch(error){
              authStorage.clearAuthData();
              Get.to(() => Login());
            }
          }
        }
        final dynamic errorData =
            error.response?.data ??
            <String, dynamic>{
              'errors': <Map<String, String>>[
                <String, String>{'message': error.toString()},
              ],
            };
        // print response error
        if (shouldShowRequestDetails) {
          showRequestDetails(
            method: method.toString(),
            path: path,
            fullUrl: fullUrl,
            formatResponse: formatResponse,
            className: className,
            body: body.toString(),
            headers: dio.options.headers,
            queryParameters: dio.options.queryParameters.toString(),
            response: errorData,
            isError: true,
          );
        }
        if (shouldShowMessage) {
          showMessage(
            description:
                errorData['errors'] != null && errorData['errors'].length > 0
                ? errorData['errors'][0]['message']
                : errorData['message'],
          );
        }
      } else {
        if (shouldShowRequestDetails) {
          showRequestDetails(
            method: method.toString(),
            path: path,
            fullUrl: fullUrl ?? (baseUrl + path!),
            formatResponse: formatResponse,
            className: className,
            body: body.toString(),
            headers: dio.options.headers,
            queryParameters: dio.options.queryParameters.toString(),
            response: error,
            isError: true,
            otherCatch: true,
          );
        }
      }
      if (onError != null) {
        onError(error);
      }
      dismissLoading();
    }
  }

  void signOutUserAbdOpenSignInSheet() {
    myAppController.onSignOut();
  }
}

enum ApiMethods { get, post, put, delete, patch }
