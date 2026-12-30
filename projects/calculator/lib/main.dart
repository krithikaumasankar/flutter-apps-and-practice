
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  String inputValue = "";
  String calculatedvalue = "";
  String operator = "";

  // Function to perform calculation
  double calculate(double a, double b, String op) {

    if (op == "+") {
      return a + b;
    }
    else if (op == "-") {
      return a - b;
    }
    else if (op == "*") {
      return a * b;
    }
    else {
      return a / b;
    }
  }

  // Format result
  String formatNumber(double value) {

    if (value == value.toInt()) {
      return value.toInt().toString();
    }

    return value.toString();
  }

  // Calculator button
  Widget calcButton(String text, Color bgColor) {

    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(5),

        child: InkWell(
          borderRadius: BorderRadius.circular(100),

          onTap: () {

            if (text == "Clear") {

              setState(() {
                inputValue = "";
                calculatedvalue = "";
                operator = "";
              });

            }

            else if (text == "+" ||
                     text == "-" ||
                     text == "*" ||
                     text == "/") {

              setState(() {

                if (inputValue.isNotEmpty) {

                  if (calculatedvalue.isNotEmpty &&
                      operator.isNotEmpty) {

                    double first = double.parse(calculatedvalue);
                    double second = double.parse(inputValue);

                    if (operator == "/" && second == 0) {
                      inputValue = "Cannot divide by zero";
                      calculatedvalue = "";
                      operator = "";
                      return;
                    }

                    calculatedvalue = formatNumber(
                      calculate(first, second, operator)
                    );

                  }
                  else {
                    calculatedvalue = inputValue;
                  }

                  inputValue = "";
                  operator = text;

                }

                else if (calculatedvalue.isNotEmpty) {
                  operator = text;
                }

              });

            }

            else if (text == "=") {

              setState(() {

                if (calculatedvalue.isNotEmpty &&
                    inputValue.isNotEmpty &&
                    operator.isNotEmpty) {

                  double first = double.parse(calculatedvalue);
                  double second = double.parse(inputValue);

                  if (operator == "/" && second == 0) {
                    inputValue = "Cannot divide by zero";
                  }
                  else {

                    inputValue = formatNumber(
                      calculate(first, second, operator)
                    );

                  }

                  calculatedvalue = "";
                  operator = "";

                }

              });

            }

            else if (text == ".") {

              setState(() {

                if (!inputValue.contains(".") &&
                    inputValue != "Cannot divide by zero") {

                  inputValue = inputValue.isEmpty
                      ? "0."
                      : inputValue + ".";

                }

              });

            }

            else {

              setState(() {

                if (inputValue == "Cannot divide by zero") {
                  inputValue = "";
                }

                inputValue = inputValue + text;

              });

            }

          },

          child: Container(
            width: double.infinity,
            height: double.infinity,

            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(100),
            ),

            alignment: Alignment.center,

            child: FittedBox(
              fit: BoxFit.scaleDown,

              child: Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.black,

        body: SafeArea(
          child: Column(
            children: [

              // Display section
              Expanded(
                flex: 3,

                child: Container(
                  width: double.infinity,

                  alignment: Alignment.bottomRight,

                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      Text(
                        calculatedvalue.isEmpty
                            ? ""
                            : "$calculatedvalue $operator",

                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 25,
                        ),
                      ),

                      FittedBox(
                        fit: BoxFit.scaleDown,

                        child: Text(
                          inputValue,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 60,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              // Calculator buttons
              Expanded(
                flex: 7,

                child: Column(
                  children: [

                    Expanded(
                      child: Row(
                        children: [
                          calcButton("7", Colors.white38),
                          calcButton("8", Colors.white38),
                          calcButton("9", Colors.white38),
                          calcButton("/", Colors.orange),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          calcButton("4", Colors.white38),
                          calcButton("5", Colors.white38),
                          calcButton("6", Colors.white38),
                          calcButton("*", Colors.orange),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          calcButton("1", Colors.white38),
                          calcButton("2", Colors.white38),
                          calcButton("3", Colors.white38),
                          calcButton("-", Colors.orange),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          calcButton("0", Colors.white38),
                          calcButton(".", Colors.white38),
                          calcButton("=", Colors.orange),
                          calcButton("+", Colors.orange),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Row(
                        children: [
                          calcButton("Clear", Colors.black),
                        ],
                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
