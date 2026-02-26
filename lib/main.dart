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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CalculatorHomePage(title: 'Calculator'),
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

  void onNumberPressed(String digit) {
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
              expression = '';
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
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 140,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    expression,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    displayValue,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton(label: 'C', onPressed: () => onClearPressed(), color: Colors.red),
                CalcButton(label: '÷', onPressed: () => onOperatorPressed('÷'), color: Colors.blue),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton(label: '7', onPressed: () => onNumberPressed('7'), color: Colors.blueGrey),
                CalcButton(label: '8', onPressed: () => onNumberPressed('8'), color: Colors.blueGrey),
                CalcButton(label: '9', onPressed: () => onNumberPressed('9'), color: Colors.blueGrey),
                CalcButton(label: '×', onPressed: () => onOperatorPressed('×'), color: Colors.blue),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton(label: '4', onPressed: () => onNumberPressed('4'), color: Colors.blueGrey),
                CalcButton(label: '5', onPressed: () => onNumberPressed('5'), color: Colors.blueGrey),
                CalcButton(label: '6', onPressed: () => onNumberPressed('6'), color: Colors.blueGrey),
                CalcButton(label: '-', onPressed: () => onOperatorPressed('-'), color: Colors.blue),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton(label: '1', onPressed: () => onNumberPressed('1'), color: Colors.blueGrey),
                CalcButton(label: '2', onPressed: () => onNumberPressed('2'), color: Colors.blueGrey),
                CalcButton(label: '3', onPressed: () => onNumberPressed('3'), color: Colors.blueGrey),
                CalcButton(label: '+', onPressed: () => onOperatorPressed('+'), color: Colors.blue),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton(label: '0', onPressed: () => onNumberPressed('0'), color: Colors.blueGrey),
                CalcButton(label: '=', onPressed: () => onEqualsPressed(), color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CalcButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const CalcButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.color,
  });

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
        scale: _pressed ? 0.88 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: _pressed ? widget.color.withOpacity(0.7) : widget.color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}