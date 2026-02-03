import 'package:flutter/material.dart';
import 'package:calculator/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const CalcPage(title: "Flutter Calculator");
}

class CalcPage extends StatefulWidget {
  const CalcPage({super.key, required this.title});

  final String title;

  @override
  State<CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<CalcPage> {

  String userInput = "0";
  String currentOp = "";
  bool isAnswer = false;
  String firstNumber = "";

  final List<String> buttons = [
    "C", "AC", "%", '/',
    "7", "8", "9", "x",
    "4", "5", "6", "-",
    "1", "2", "3", "+",
    "+/-", "0", ".", "=",
  ];



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Calculator",
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                alignment: Alignment.bottomRight,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        userInput,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 60,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: GridView.builder(
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                  itemBuilder: (BuildContext context, int index) {
                    String btnText = buttons[index];
                    return CalcButton(
                        color: getButtonColor(buttons[index]),
                        textColor: Colors.white,
                        buttonText: btnText,
                        onTap: () {

                          if (btnText == "C") {

                            setState(() {
                              if (userInput.length == 1) {
                                userInput = "0";
                              } else if (userInput.isNotEmpty) {
                                userInput = userInput.substring(0, userInput.length - 1);
                              }
                            });

                          } else if (btnText == "AC") {
                            setState(() {
                              userInput = "0";
                              firstNumber = "";
                            });
                          } else if (isNum(btnText)){
                            setState(() {
                              if (userInput != "0") {
                                userInput += btnText;
                              } else {
                                userInput = btnText;
                              }
                            });
                          } else if (btnText == ".") {
                            if (!userInput.contains(".")) {
                              setState(() {
                                userInput += ".";
                              });
                            }
                          } else if (isOperator(btnText)) {
                            if (btnText == "=") {
                              if (firstNumber.isNotEmpty) {
                                double a = double.parse(firstNumber);
                                double b = double.parse(userInput);
                                double res = 0;
                                switch (currentOp) {
                                  case "/": res = a/b; break;
                                  case "x": res = a*b; break;
                                  case "-": res = a-b; break;
                                  case "+": res = a+b; break;
                                }
                                setState(() {
                                  userInput = trimDouble(res);
                                  isAnswer = true;
                                });
                              }
                              return;
                            }
                            setState((){
                              firstNumber = userInput;
                              userInput = "0";
                              currentOp = btnText;
                            });
                          } else if (btnText == "+/-") {
                            double num = -double.parse(userInput);
                            setState(() {
                              userInput = trimDouble(num);
                            });
                          } else if (btnText == "%") {
                            if (userInput == "0" || userInput.isEmpty) {
                              return;
                            }
                            if (firstNumber.isEmpty) {
                              double res = double.parse(userInput);
                              res = res / 100;
                              setState((){
                                userInput = trimDouble(res);
                              });
                            } else {
                              double a = double.parse(firstNumber);
                              double b = double.parse(userInput);
                              double res = a / 100 * b;
                              setState(() {
                                 userInput = trimDouble(res);
                              });
                            }
                          }
                          
                          
                          if (isAnswer) {
                            setState(() {
                              userInput = "0";
                              isAnswer = false;
                            });
                          }
                        },
                    );
                  },
              ),
            )
          ],
        )
      ),
    );
  }

}


Color getButtonColor(String x)
{
  if (isOperator(x)){
    return Colors.orange;
  } else if (isFunc(x)) {
    return Colors.grey;
  } else {
    return Colors.white12;
  }
}

bool isOperator(String x) {
  if (x == "/" || x == "-" || x == "+" || x == "=" || x == "x") {
    return true;
  }
  return false;
}

bool isFunc(String x){
  if (x == "C" || x == "AC" || x == "%") {
    return true;
  }
  return false;
}

bool isNum(String x) {
  return double.tryParse(x) != null;
}

String trimDouble(double x) {
  if (x % 1 == 0)  {
    return  x.toInt().toString();
  }
  return x.toStringAsFixed(4);
}


