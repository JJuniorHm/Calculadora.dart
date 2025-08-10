import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora',
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String _output = "0";
  double _num1 = 0;
  String _operador = "";
  bool _nuevaEntrada = true;

  void _presionarBoton(String valor) {
    setState(() {
      if (valor == "C") {
        _output = "0";
        _num1 = 0;
        _operador = "";
        _nuevaEntrada = true;
      } else if (valor == "+" || valor == "-" || valor == "×" || valor == "÷") {
        _calcular();
        _operador = valor;
        _nuevaEntrada = true;
      } else if (valor == "=") {
        _calcular();
        _operador = "";
        _nuevaEntrada = true;
      } else if (valor == ".") {
        if (!_output.contains(".")) {
          _output += ".";
          _nuevaEntrada = false;
        }
      } else {
        if (_nuevaEntrada) {
          _output = valor;
          _nuevaEntrada = false;
        } else {
          _output += valor;
        }
      }
    });
  }

  void _calcular() {
    double num2 = double.tryParse(_output) ?? 0;
    if (_operador.isEmpty) {
      _num1 = num2;
      _output = _formatear(num2);
      return;
    }

    double resultado = _num1;
    if (_operador == "+") resultado += num2;
    if (_operador == "-") resultado -= num2;
    if (_operador == "×") resultado *= num2;
    if (_operador == "÷") resultado = num2 != 0 ? resultado / num2 : double.nan;

    _num1 = resultado;
    _output = resultado.isNaN ? "Error" : _formatear(resultado);
  }

  String _formatear(double numero) {
    return (numero % 1 == 0) ? numero.toInt().toString() : numero.toString();
  }

  Widget _boton(String texto, Color color) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () => _presionarBoton(texto),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 24, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> botones = [
      {"txt": "7", "color": Colors.blueGrey},
      {"txt": "8", "color": Colors.blueGrey},
      {"txt": "9", "color": Colors.blueGrey},
      {"txt": "÷", "color": Colors.orange},
      {"txt": "4", "color": Colors.blueGrey},
      {"txt": "5", "color": Colors.blueGrey},
      {"txt": "6", "color": Colors.blueGrey},
      {"txt": "×", "color": Colors.orange},
      {"txt": "1", "color": Colors.blueGrey},
      {"txt": "2", "color": Colors.blueGrey},
      {"txt": "3", "color": Colors.blueGrey},
      {"txt": "-", "color": Colors.orange},
      {"txt": "C", "color": Colors.red},
      {"txt": "0", "color": Colors.blueGrey},
      {"txt": ".", "color": Colors.blueGrey},
      {"txt": "+", "color": Colors.orange},
      {"txt": "=", "color": Colors.green},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("                  Calculadora"),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.indigo.shade700,
            alignment: Alignment.bottomRight,
            padding: const EdgeInsets.all(32),
            child: Text(
              _output,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: botones.length,
              itemBuilder: (context, index) {
                return _boton(botones[index]["txt"], botones[index]["color"]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
