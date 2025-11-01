import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';


class DioConfig {
  static Dio createRequest() {
    var dio = Dio(
      BaseOptions(
        validateStatus: (int? statusCode) {
          if (statusCode != null) {
            if (statusCode >= 100 && statusCode <= 511) {
              return true;
            } else {
              return false;
            }
          } else {
            return false;
          }
        },
        receiveDataWhenStatusError: true,
      ),
    );
    dio.options.connectTimeout = const Duration(seconds: 3600);
    dio.options.receiveTimeout = const Duration(seconds: 3600);
    dio.options.sendTimeout = const Duration(seconds: 5);
    return dio;
  }
}

bool checkStatus(int? status) {
  if (status != null && status >= 200 && status < 300) {
    return true;
  } else {
    return false;
  }
}

