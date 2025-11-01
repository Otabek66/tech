abstract class TestState {

}
class InitialState extends TestState{
  InitialState();
}
class LoadingState extends TestState{
  LoadingState();
}

class ErrorState extends TestState{
  dynamic e;
  ErrorState(this.e);
}

class SuccessState extends TestState{
  // List regionList;
  dynamic variableList;
  SuccessState(this.variableList);

}

class TestEndState extends TestState{
  dynamic response;
  TestEndState(this.response);

}