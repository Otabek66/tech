import 'package:dio/dio.dart';
import 'package:fairtech/config/dio_congig.dart';
import 'package:fairtech/core/constants/url/url_const.dart';

class TestService {
  static Future getTest() async {
    try {
      Response response = await DioConfig.createRequest().get(
        '${Urls.baseUrl}/api/v.1/fields-and-question/get-fields-and-question/10',
      );
      if (response.statusCode == 200) {
        return response;
      } else {
        return "Test Errror ${response.statusCode} ${response.statusMessage}";
      }
    } on DioException catch (e) {
      return errorResponse(e);
    }
  }

  static Future getRegion() async {
    try {
      Response response = await DioConfig.createRequest().get(
        '${Urls.baseUrl}/api/v.1/geographical-region/get-region-soatos',
      );
      print(response.toString());
      if (response.statusCode == 200) {
        return response;
      } else {
        return "Test Errror ${response.statusCode} ${response.statusMessage}";
      }
    } on DioException catch (e) {
      return errorResponse(e);
    }
  }
  
  static Future saveTest(Map participantsList, List answerOfQuestions) async {
    try {
      print(participantsList);
      print(answerOfQuestions);
      Response response = await DioConfig.createRequest()
          .post('${Urls.baseUrl}/api/v.1/participants/create', data: {
        "answerOfQuestions": answerOfQuestions,
          "participantsList": participantsList
      });
      
      print(response.toString());
      if (response.statusCode == 200) {
        return response;
      } else {
        return "Test Errror ${response.statusCode} ${response.statusMessage}";
      }
    } on DioException catch (e) {
      return errorResponse(e);
    }
  }
}

String errorResponse(dynamic e) {
  // throw e;
  if (e.type == DioExceptionType.connectionError) {
    return "getUserAction Connect Tipe out";
  } else if (e.type == DioExceptionType.receiveTimeout) {
    return "getUserAction Recive timeot";
  } else if (e.type == DioExceptionType.sendTimeout) {
    return "getUserAction Send Timeout";
  } else if (e.type == DioExceptionType.connectionError) {
    return "getUserAction Internet connection error";
  } else if (e.type == DioExceptionType.badResponse) {
    return "getUserAction Bad response";
  } else {
    return "getUserAction Unknown error";
  }
}
class ParticipantsList{
  String StartDate;
  ParticipantsList(this.StartDate);
}