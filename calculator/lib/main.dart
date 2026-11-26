import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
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
  static const _white = Color(0xFFFFFFFF);
  static const _blue = Color(0xFF005DB2);
  static const _gray = Color(0xFF303136);
  static const _lightGray = Color(0xFF616161);
  static const _black = Color(0xFF17181A);

  String _input = '';
  String _output = '0';

  void _press(String key) {
    setState(() {
      if (key == 'AC') {
        _input = '';
        _output = '0';
        return;
      }
      if (key == '⌫') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);
        }
        _compute();
        return;
      }
      if (key == '=') {
        if (_input.isEmpty) return;
        try {
          final v = _eval(_input);
          final text = v == v.roundToDouble()
              ? v.toInt().toString()
              : v.toStringAsFixed(4).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
          _input = text;
          _output = text;
        } catch (_) {
          _output = 'Error';
        }
        return;
      }
      if (key == '%') {
        if (_input.isEmpty) return;
        try {
          _input = (double.parse(_input) / 100).toString();
          _compute();
        } catch (_) {}
        return;
      }
      final op = key == '×' ? '*' : key == '÷' ? '/' : key == '−' ? '-' : key;
      if ('+-*/'.contains(op) &&
          _input.isNotEmpty &&
          '+-*/'.contains(_input[_input.length - 1])) {
        _input = _input.substring(0, _input.length - 1) + op;
      } else {
        _input += op;
      }
      _compute();
    });
  }

  void _compute() {
    if (_input.isEmpty) {
      _output = '0';
      return;
    }
    try {
      final v = _eval(_input);
      _output = v == v.roundToDouble()
          ? v.toInt().toString()
          : v.toStringAsFixed(4).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    } catch (_) {}
  }

  double _eval(String s) {
    final tokens = <String>[];
    var cur = '';
    for (var i = 0; i < s.length; i++) {
      final c = s[i];
      if ('+-*/'.contains(c)) {
        if (cur.isNotEmpty) {
          tokens.add(cur);
          cur = '';
        }
        if (c == '-' && (tokens.isEmpty || '+-*/'.contains(tokens.last))) {
          cur = '-';
          continue;
        }
        tokens.add(c);
      } else {
        cur += c;
      }
    }
    if (cur.isNotEmpty) tokens.add(cur);

    final stage = <String>[];
    var i = 0;
    while (i < tokens.length) {
      final t = tokens[i];
      if (t == '*' || t == '/') {
        final a = double.parse(stage.removeLast());
        final b = double.parse(tokens[i + 1]);
        stage.add((t == '*' ? a * b : a / b).toString());
        i += 2;
      } else {
        stage.add(t);
        i++;
      }
    }

    var total = double.parse(stage.first);
    i = 1;
    while (i < stage.length) {
      final op = stage[i];
      final v = double.parse(stage[i + 1]);
      total = op == '+' ? total + v : total - v;
      i += 2;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Expanded(child: _display()),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    _row(['AC', '⌫', '%', '÷']),
                    _row(['7', '8', '9', '×']),
                    _row(['4', '5', '6', '−']),
                    _row(['1', '2', '3', '+']),
                    _row(['0', '.', '=']),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _display() {
    return Container(
      alignment: Alignment.bottomRight,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            _input.isEmpty ? '0' : _input,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: const TextStyle(color: _lightGray, fontSize: 22),
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              _output,
              style: const TextStyle(
                color: _white,
                fontSize: 64,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(List<String> keys) {
    return Row(
      children: keys.map((k) {
        final isEqual = k == '=';
        final isOp = ['÷', '×', '−', '+'].contains(k);
        final isAction = ['AC', '⌫', '%'].contains(k);

        final bg = isEqual || isOp ? _blue : _gray;
        final fg = isAction ? _lightGray : _white;

        return Expanded(
          flex: k == '0' ? 2 : 1,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: AspectRatio(
              aspectRatio: k == '0' ? 2.2 : 1,
              child: Material(
                color: bg,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _press(k),
                  child: Center(
                    child: Text(
                      k,
                      style: TextStyle(
                        color: fg,
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}