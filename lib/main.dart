import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CalculatorHomePage(title: 'Calculator App'),
    );
  }
}

class CalculatorHomePage extends StatefulWidget {
  const CalculatorHomePage({super.key, required this.title});
  final String title;

  @override
  State<CalculatorHomePage> createState() => _CalculatorHomePageState();
}

class _CalculatorHomePageState extends State<CalculatorHomePage> {
  String displayValue = '0';
  String firstNumber = '';
  String currentOperator = '';
  bool waitingForSecondNumber = false;
  String expression = '';

  void onNumberPressed(String digit){
    setState(() {
      if (displayValue == '0') {
        displayValue = digit;
      } else {
        displayValue = displayValue + digit;
      }
    });
  }

  void onOperatorPressed(String operator) {
    setState(() {
      expression = '$displayValue $operator';
      firstNumber = displayValue;
      currentOperator = operator;
      waitingForSecondNumber = true;
      displayValue = '0';
    });
  }

  void onEqualsPressed() {
    setState(() {
      if (waitingForSecondNumber) {
        double num1 = double.parse(firstNumber);
        double num2 = double.parse(displayValue);
        double result;

        switch (currentOperator) {
          case '+':
            result = num1 + num2;
            break;
          case '-':
            result = num1 - num2;
            break;
          case '×':
            result = num1 * num2;
            break;
          case '÷':
            if (num2 == 0) {
              displayValue = 'Error';
              return;
            }
            result = num1 / num2;
            break;
          default:
            result = 0;
        }

        if (result == result.toInt()) {
          displayValue = result.toInt().toString();
        } else {
          displayValue = result.toString();
        }
        expression = '$expression $displayValue =';
        waitingForSecondNumber = false;
      }
    });
  }

  void onClearPressed() {
    setState(() {
      expression = '';
      displayValue = '0';
      firstNumber = '';
      currentOperator = '';
      waitingForSecondNumber = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(expression, style: const TextStyle(fontSize: 18, color: Colors.grey)),
            Text(displayValue, style: const TextStyle(fontSize: 32)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcButton(
                  label: 'C', 
                  onPressed: () => onClearPressed()
                ),
                CalcButton(
                  label: '÷', 
                  onPressed: () => onOperatorPressed('÷'),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcButton(
                  label: '7', 
                  onPressed: () => onNumberPressed('7'),
                ),
                CalcButton(
                  label: '8', 
                  onPressed: () => onNumberPressed('8'),
                ),
                CalcButton(
                  label: '9',
                  onPressed: () => onNumberPressed('9'),
                ),
                CalcButton(
                  label: '×',
                  onPressed: () => onOperatorPressed('×'),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcButton(
                  label: '4', 
                  onPressed: () => onNumberPressed('4'),
                ),
                CalcButton(
                  label: '5', 
                  onPressed: () => onNumberPressed('5'),
                ),
                CalcButton(
                  label: '6', 
                  onPressed: () => onNumberPressed('6'),
                ),
                CalcButton(
                  label: '-', 
                  onPressed:() => onOperatorPressed('-'),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcButton(
                  label: '1', 
                  onPressed: () => onNumberPressed('1'),
                ),
                CalcButton(
                  label: '2', 
                  onPressed: () => onNumberPressed('2'),
                ),
                CalcButton(
                  label: '3', 
                  onPressed: () => onNumberPressed('3'),
                ),
                CalcButton(
                  label: '+', 
                  onPressed:() => onOperatorPressed('+'),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalcButton(
                  label: '0', 
                  onPressed: () => onNumberPressed('0'),
                ),
                CalcButton (
                  label: '=',
                  onPressed: () => onEqualsPressed(), 
                )
              ],
            )
          ],
        ),
      )
    );
  }
}

class CalcButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const CalcButton({super.key, required this.label, required this.onPressed});

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed ? 0.85 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: ElevatedButton(
          onPressed: null,
          child: Text(widget.label, style: const TextStyle(fontSize: 32)),
        ),
      ),
    );
  }
}