import 'package:dio/dio.dart';
import 'package:fairtech/screens/Test/state/test_state.dart';
import 'package:fairtech/service/testSetvice/test_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestCubit extends Cubit<TestState> {
  TestCubit() : super(InitialState());

  getRegion() async {
    emit(LoadingState());

    await TestService.getRegion().then((dynamic response) {
      if (response is Response) {
        TestGlobal.regionList.clear();
        // TestGlobal.regionList.add("");
        TestGlobal.regionListAllData = response.data;

        for (var e in response.data) {
          TestGlobal.regionList.add(e["nameLt"]);
          print(e["nameLt"]);
        }
        print("GETREGION >>>>> ${response.data[0]["nameUz"]}");
        emit(SuccessState(TestGlobal.testList));
      } else {
        emit(ErrorState(response));
      }
    });
  }

  getTest() async {
    emit(LoadingState());
    await TestService.getTest().then((dynamic response) async {
      if (response is Response) {
        TestGlobal.testList.clear();
        TestGlobal.answerIds.clear();
        TestGlobal.questionId.clear();
        // TestGlobal.regionList.add("");
        for (var e in response.data) {
          List idList=[];
          TestGlobal.questionId.add(e["question"]['id']);
          TestGlobal.testList.add(
              TestModel(e["question"]['nameUz'], e["question"]['answers']));
          // print("GETTEST>>>>>> ${e['question']['answers'][0]['nameUz']}");

      // List listNew=  List.generate(e["question"]['answers'].length, (index) {
      //       return TestGlobal.idList.add(e["question"]["answers"][index]["id"]);
      //     });
        for (var i = 0; i < e["question"]['answers'].length; i++) {
          idList.add(e["question"]["answers"][i]["id"]);
        } 
        TestGlobal.answerIds.add(idList);
        }
        print(TestGlobal.answerIds);
        print(TestGlobal.testList[0].answer);
        emit(SuccessState(TestGlobal.testList));
      } else {
        emit(ErrorState(response));
      }
    });
  }

  postTest(Map participantsList, List answerOfQuestions) async {
    emit(LoadingState());
    await TestService.saveTest(participantsList,answerOfQuestions).then((dynamic response) {
      if (response is Response) {
        print(response.data);
        emit(TestEndState(response.data));
      } else {
        print(response);
        emit(ErrorState(response));
      }
    });
  }
}

class TestModel {
  String test;
  List answer = [];
  TestModel(this.test, this.answer);
}

class TestGlobal {
  static List<TestModel> testList = [];
  static List idList = [];
  static List questionId = [];
  static List answerIds = [];
  static List<String> regionList = [];
  static dynamic regionListAllData;
//  static
}
