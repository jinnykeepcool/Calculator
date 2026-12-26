
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Calculator(title: 'Calculator'),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key, required this.title});

  final String title;

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _output = "0";
  String _currentNumber = "";
  String _operation = "";
  double _num1 = 0;
  bool _newnumber = true;

  void _buttonPressed(String buttonText) {
    setState(() {

      if (buttonText == "C") {
        _output = "0";
        _currentNumber = "";
        _operation = "";
        _num1 = 0;
        _newnumber = true;

      } else if (buttonText == "±") {
        if (_output != "Error") {
          double _currentValue = double.parse(_output);
          _output = (_currentValue * -1).toString();
        }

      } else if (buttonText == "%") {
        if (_output != "Error") {
          double _currentValue = double.parse(_output);
          _output = (_currentValue / 100).toString();
        }

      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "x" ||
          buttonText == "÷") {

        if (_output == "Error") return;

        _num1 = double.parse(_output);
        _operation = buttonText;
        _newnumber = true;

      } else if (buttonText == "=") {

        if (_operation == "" || _output == "Error") return;

        double _num2 = double.parse(_output);

        switch (_operation) {
          case "+":
            _output = (_num1 + _num2).toString();
            // _output = "Hello World";
            break;

          case "-":
            _output = (_num1 - _num2).toString();
            break;

          case "x":
            _output = (_num1 * _num2).toString();
            break;

          case "÷":
            if (_num2 != 0) {
              _output = (_num1 / _num2).toString();
            } else {
              _output = "Error";
            }
            break;
        }

        _newnumber = true;
        _operation = "";

        // Format decimal result
        if (!['Error', 'Infinity', 'NaN'].contains(_output)) {
          double dbIOutput = double.parse(_output);

          _output = dbIOutput
              .toStringAsFixed(8)
              .replaceAll(RegExp(r"0+$"), "")
              .replaceAll(RegExp(r"\.$"), "");

          if (_output == "-0" || _output.isEmpty) {
            _output = "0";
          }
        }

      } else {

        if (_output == "Error") {
          _output = "0";
          _newnumber = true;
        }

        if (_newnumber) {
          _output = buttonText == "." ? "0." : buttonText;
          _newnumber = false;

        } else {

          if (buttonText == "." && _output.contains(".")) {
            return;
          }

          _output = _output + buttonText;
        }
      }
    });
  }

  Widget _buildButton(String buttonText, {Color? color}) {
    bool isZero = buttonText == "0";

    bool isOperation = ["+", "-", "x", "÷", "="].contains(buttonText);

    bool isFunction = ["C", "±", "%"].contains(buttonText);

    return Expanded(
      flex: isZero ? 2 : 1,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ??
                (isOperation
                    ? const Color(0xffff9500)
                    : isFunction
                        ? const Color(0xff9e9e9e)
                        : const Color(0xff333333)),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(24),
            shape: isZero
                ? const StadiumBorder()
                : const CircleBorder(),
            elevation: 0,
          ),
          onPressed: () => _buttonPressed(buttonText),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [

              // Display
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(20),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _output,
                      style: const TextStyle(
                        fontSize: 70,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              // Row 1
              Expanded(
                child: Row(
                  children: [
                    _buildButton("C"),
                    _buildButton("±"),
                    _buildButton("%"),
                    _buildButton("÷"),
                  ],
                ),
              ),

              // Row 2
              Expanded(
                child: Row(
                  children: [
                    _buildButton("7"),
                    _buildButton("8"),
                    _buildButton("9"),
                    _buildButton("x"),
                  ],
                ),
              ),

              // Row 3
              Expanded(
                child: Row(
                  children: [
                    _buildButton("4"),
                    _buildButton("5"),
                    _buildButton("6"),
                    _buildButton("-"),
                  ],
                ),
              ),

              // Row 4
              Expanded(
                child: Row(
                  children: [
                    _buildButton("1"),
                    _buildButton("2"),
                    _buildButton("3"),
                    _buildButton("+"),
                  ],
                ),
              ),

              // Row 5
              Expanded(
                child: Row(
                  children: [
                    _buildButton("0"),
                    _buildButton("."),
                    _buildButton("="),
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
