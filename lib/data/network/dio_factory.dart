// ignore_for_file: constant_identifier_names

import 'package:complete_advanced_flutter/app/app_prefs.dart';
import 'package:complete_advanced_flutter/app/constant.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

const String ApplicationJson = "application/json";
const String CONTENT_TYPE = "Content-Type";
const String Accept = "Accept";
const String AUTHORIZATION = "Authorization";
const String DEFAULT_LANGUAGE = "language";

class DioFactory {
  final AppPrefences _appPreferences;
  DioFactory(this._appPreferences);
  Future<Dio> getDio() async {
    Dio dio = Dio();
    // ignore: no_leading_underscores_for_local_identifiers
    int _timeOut = 60 * 1000; // 1 min
    String language = await _appPreferences.getAppLanguage();
    Map<String, String> headers = {
      CONTENT_TYPE: ApplicationJson,
      Accept: ApplicationJson,
      AUTHORIZATION: Constant.token,
      DEFAULT_LANGUAGE: language,
    };
    dio.options = BaseOptions(
      baseUrl: Constant.baseUrl,
      connectTimeout: Duration(minutes: _timeOut),
      receiveTimeout: Duration(minutes: _timeOut),
      //connectTimeout: _timeOut,
      //receiveTimeout: _timeOut,
      headers: headers,
    );

    if (kReleaseMode) {
      print("Release mode no logs");
    } else {
      dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        responseBody: true,
        responseHeader: true,
      ));
    }
    return dio;
  }
}
