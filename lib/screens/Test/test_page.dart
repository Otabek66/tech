import 'package:fairtech/core/constants/color/color_const.dart';
import 'package:fairtech/core/extension/size_extension.dart';
import 'package:fairtech/screens/Test/cubit/test_cubit.dart';
import 'package:fairtech/screens/Test/state/test_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class TestPage extends StatefulWidget {
  const TestPage({super.key});
  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  @override
  void initState() {
    print("Init state");
    Future.delayed(Duration.zero).then(
      (value) {
        return _showTesDialog();
      },
    );
    super.initState();
  }

  String dropdownValue = "";
  String startDate = "";
  String endDate = "";
  int selectedLenght = 0;
  List<List<bool>> selectedList = [
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false],
    [false, false, false, false, false, false]
  ];
  bool selected = false;
  TextEditingController nameController = TextEditingController(text: "");
  TextEditingController telNomerController = TextEditingController(text: "");
  List<String> list = <String>["A", "B", "C", "D", "E", "F", "G"];
  // TextEditingController Controller = TextEditingController();
  var maskFormatter = MaskTextInputFormatter(
      mask: '+998 ## ### ## ##',
      filter: {"#": RegExp(r'[0-9]')},
      type: MaskAutoCompletionType.lazy);
  List values = ["A", "B", "C", "D"];
  String _character = "A";
  @override
  Widget build(BuildContext context) {
    print("In build $selected");
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorsConst.l246256,
          title: Row(
            children: [
              const Text("Test"),
              Container()
            ],
          ),
        ),
        body: BlocBuilder<TestCubit, TestState>(builder: (context, state) {
          if (state is SuccessState) {
            return Column(
              children: [
                Expanded(
                  flex:10,
                  child: ListView.builder(
                    itemCount: TestGlobal.testList.length,
                    itemBuilder: (context, index) {
                      List _selectedList = selectedList[index];
                      List test = TestGlobal.testList[index].answer;
                      return Container(
                          // height: context.height * 200,
                          width: double.infinity,
                          color: Colors.white,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.all(10),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${index + 1}. ${TestGlobal.testList[index].test}",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                Column(
                                    children:
                                        List.generate(test.length, (index) {
                                  return ListTile(
                                    selected: _selectedList[index],
                                    // tileColor: Colors.red,
                                    // selectedColor: Colors.red,
                                    // selectedTileColor: Colors.red,
                                    onTap: () {
                                      selectedLenght = 0;
                                      
                                      for (var i = 0;
                                          i < _selectedList.length;
                                          i++) {
                                        _selectedList[i] = false;
                                      }
                  
                                      _selectedList[index] =
                                          !_selectedList[index];
                  
                                      for (var i = 0;
                                          i < selectedList.length;
                                          i++) {
                                        for (var j = 0;
                                            j < selectedList[i].length;
                                            j++) {
                                          if (selectedList[i][j] == true) {
                                            selectedLenght++;
                                          }
                                        }
                                      }
                                      setState(() {});
                                      print(selected);
                                    },
                                    title: Text(
                                      "${list[index]}) ${test[index]["nameUz"].toString()}",
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  );
                                })),
                              ]));
                    },
                  ),
                ),
                Expanded(
                  // color: Colors.red,
                  // height: context.height*60,
                  child: Center(
                      child: InkWell(
                          onTap: () {
                            print("Selected Lenght $selectedLenght");
                            if (selectedLenght == 10) {
                              List idList = [];
                              var soato;
                              final DateTime now = DateTime.now();
                              print(DateFormat('dd-MM-yyyy hh:mm:ss')
                                  .format(now));
                              endDate =
                                  DateFormat('dd-MM-yyyy hh:mm:ss').format(now);
                              for (var e in TestGlobal.regionListAllData) {
                                if (e["nameLt"] == dropdownValue) {
                                  soato = e["soato"];
                                }
                              }
                              Map participantsList = {
                                "startDate": startDate,
                                "endDate": endDate,
                                "id": null,
                                "isTest": "ONTALIKTEST",
                                "code": "ONTALIKTEST",
                                "isMaxQuestions": 10,
                                "questionnaireId": null,
                                "phoneNumber": telNomerController.text,
                                "userName": nameController.text,
                                "soato": soato,
                                "createdAt": endDate,
                                "partakeNameTypeId": null
                              };
                              for (var i = 0;
                                  i < TestGlobal.answerIds.length;
                                  i++) {
                                for (var j = 0;
                                    j < TestGlobal.answerIds[i].length;
                                    j++) {
                                  if (selectedList[i][j]) {
                                    idList.add(TestGlobal.answerIds[i][j]);
                                  }
                                }
                              }
                              print(idList);
                              print(TestGlobal.questionId);
                              List answerOfQuestions =
                                  List.generate(idList.length, (index) {
                                return {
                                  "answerBoolean": true,
                                  "answerIds": [idList[index]],
                                  'code': "ONTALIKTEST",
                                  "isOther": false,
                                  'isTest': "ONTALIKTEST",
                                  'questionId': TestGlobal.questionId[index],
                                  'questionTypeId': 2,
                                  'textAnswer': ""
                                };
                              });
                  
                              context.read<TestCubit>().postTest(
                                  participantsList, answerOfQuestions);
                            }
                  
                            // print(dropdownValue);
                            // print(participantsList);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                                color: selectedLenght == 10
                                    ? ColorsConst.white
                                    : Colors.grey,
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5)),
                                border: Border.all(color: ColorsConst.l246256)),
                            child: const Text(
                              "Save",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ))),
                )
              ],
            );
          } else if (state is TestEndState) {
            return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Spacer(),
                             
                              Text("Siz ${state.response["participantsList"]["isMaxQuestions"]} ta savoldan ${state.response["participantsList"]["counter"]} tasiga to'g'ri javob berdingiz",style: TextStyle(fontSize: 22,),textAlign: TextAlign.center,),
                              SizedBox(height: 10,),
                             
                              Text("Baxoyingiz: ${state.response["participantsList"]["resultStr"].toString().split(" ").first}",style: TextStyle(fontSize: 22,),textAlign: TextAlign.center,),
                              SizedBox(height: 10,),
                              Text("To'plagan balingiz: ${state.response["participantsList"]["foizliNatija"]}",style: TextStyle(fontSize: 22,),textAlign: TextAlign.center,)
                              // Spacer()
                            ]
                          ),
                        );
          } else if (state is LoadingState) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is InitialState) {
            return const Center(
              child: Text("Waiting time"),
            );
          } else {
            return const Center(
              child: Text("Uncatchable error"),
            );
          }
        }));
  }

  Future<void> _showTesDialog() async {
    context.read<TestCubit>().getRegion();
    context.read<TestCubit>().getTest();
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return BlocBuilder<TestCubit, TestState>(builder: (context, state) {
          print("Soliq state $state");
          if (state is LoadingState) {
            return const SizedBox(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else if (state is InitialState) {
            return Container();
          } else if (state is SuccessState) {
            return AlertDialog(
              title: const Text("Testni boshlash uchun ma'lumotlarni kiriting"),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Ism familiya'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(hintText: "Ism familiya"),
                      ),
                    ),
                    const Text('Telefon raqam'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: TextFormField(
                        decoration: InputDecoration(hintText: "+99 8"),
                        controller: telNomerController,
                        inputFormatters: [maskFormatter],
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const Text('Viloyat'),
                    DropdownMenu<String>(
                      width: context.height*250,
                      initialSelection: "",
                      onSelected: (String? value) {
                        // This is called when the user selects an item.
                        setState(() {
                          dropdownValue = value!;
                          // for (var i = 0; i < TestGlobal.regionList.length; i++) {
                          //   TestGlobal.regionList[i] ==
                          // }
                        });
                      },
                      dropdownMenuEntries: TestGlobal.regionList
                          .map<DropdownMenuEntry<String>>((String value) {
                        return DropdownMenuEntry<String>(
                            value: value, label: value);
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  child: const Text('Orqaga'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                ),
          
                TextButton(
                  child: const Text('Boshlash'),
                  onPressed: () {
                    if (nameController.text == "" ||
                        telNomerController.text == "" ||
                        dropdownValue == "") {
                    } else {
                      startDate = DateFormat('dd-MM-yyyy hh:mm:ss')
                          .format(DateTime.now())
                          .toString();
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ],
            );
          } else if (state is ErrorState) {
            return SizedBox(
                child: Center(
              child: Text(state.e.toString()),
            ));
          } else {
            return const SizedBox(
                child: Center(
              child: Text("Nomalum xatolik"),
            ));
          }
        });
      },
    );
  }
}
