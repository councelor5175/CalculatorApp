import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart'; // مكتبة لحل المعادلات

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String userInput = ""; // المدخلات اللي بيكتبها المستخدم
  String result = "0";   // النتيجة

  // الأزرار
  final List<String> buttons = [
    "C", "DEL", "%", "/",
    "7", "8", "9", "x",
    "4", "5", "6", "-",
    "1", "2", "3", "+",
    "00", "0", ".", "=",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        children: [
          // شاشة العرض
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(userInput, style: const TextStyle(fontSize: 30, color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text(result, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),

          // الأزرار
          Expanded(
            flex: 3,
            child: GridView.builder(
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // 4 أعمدة
              ),
              itemBuilder: (context, index) {
                final btn = buttons[index];

                return GestureDetector(
                  onTap: () => onButtonClick(btn),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isOperator(btn) ? Colors.orange : Colors.grey[850],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        btn,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // تحديد إذا كان الزر عملية رياضية
  bool isOperator(String x) {
    return (x == "%" || x == "/" || x == "x" || x == "-" || x == "+" || x == "=");
  }

  // الضغط على الأزرار
  void onButtonClick(String btn) {
    setState(() {
      if (btn == "C") {
        userInput = "";
        result = "0";
      } else if (btn == "DEL") {
        if (userInput.isNotEmpty) {
          userInput = userInput.substring(0, userInput.length - 1);
        }
      } else if (btn == "=") {
        result = calculate();
      } else {
        userInput += btn;
      }
    });
  }

  // الحساب باستخدام مكتبة math_expressions
  String calculate() {
    try {
      String finalInput = userInput.replaceAll("x", "*");
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
       if (eval == eval.toInt()) {
      return eval.toInt().toString();
    } else {
      return eval.toString();
    }
    } catch (e) {
      return "Error";
    }
  }
}