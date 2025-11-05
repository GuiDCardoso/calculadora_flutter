import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String display = "";
  String operacao = "";
  double valor1 = 0;
  double valor2 = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Container(
            //Display da calculadora
            width: double.infinity,
            color: const Color(0xFFD4E2E3),
            padding: const EdgeInsets.all(20.0),
            margin: const EdgeInsets.all(20.0),
            child: Text(
              display,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 48,
                color: Colors.black,
              ),
            ),
          ),

          Row(
            children: [
              Expanded(child: getBotaoDeAcao("AC", () {})),
              Expanded(child: getBotaoDeAcao("+/-", () {})),
              Expanded(child: getBotaoDeAcao("%", () {})),
              Expanded(child: getBotaoOperacao("÷")),
            ],
          ),

          Row(
            children: [
              Expanded(child: getBotaoNumerico("7")),
              Expanded(child: getBotaoNumerico("8")),
              Expanded(child: getBotaoNumerico("9")),
              Expanded(child: getBotaoOperacao("x")),
            ],
          ),
          Row(
            children: [
              Expanded(child: getBotaoNumerico("4")),
              Expanded(child: getBotaoNumerico("5")),
              Expanded(child: getBotaoNumerico("6")),
              Expanded(child: getBotaoOperacao("-")),
            ],
          ),
          Row(
            children: [
              Expanded(child: getBotaoNumerico("1")),
              Expanded(child: getBotaoNumerico("2")),
              Expanded(child: getBotaoNumerico("3")),
              Expanded(child: getBotaoOperacao("+")),
            ],
          ),
          Row(
            children: [
              Expanded(flex: 2, child: getBotaoNumerico("0")),
              Expanded(child: getBotaoNumerico(".")),
              Expanded(child: getBotaoOperacao("=")),
            ],
          ),
        ],
      ),
    );
  }

  Widget getBotao(
    String descricao,
    void Function()? onPressed,
    Color? backgroundColor,
    Color? foregroundColor,
    int flex,
  ) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SizedBox(
        height: 80,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? Colors.white,
            foregroundColor: foregroundColor ?? Colors.white,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            padding: const EdgeInsets.all(0),
            minimumSize: flex == 2 ? const Size(160, 80) : const Size(80, 80),
            elevation: 3,
          ),
          child: Text(
            descricao,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget getBotaoDeAcao(String descricao, void Function()? onPressed) {
    void handleActionPress() {
      setState(() {
        if (descricao == "AC") {
          display = "0";
          operacao = "";
          valor1 = 0;
          valor2 = 0;
        } else if (descricao == "+/-") {
          double valorAtual = double.tryParse(display) ?? 0;
          display = (-valorAtual).toStringAsFixed(0);
        } else if (descricao == "%") {
          double valorAtual = double.tryParse(display) ?? 0;
          display = (valorAtual / 100).toStringAsFixed(8);
        }
      });
    }

    // 💡 CHAMADA CORRIGIDA: Agora, o handleActionPress está na 2ª posição
    return getBotao(
      descricao, // 1º Parâmetro: String
      handleActionPress, // 2º Parâmetro: A função de ação corrigida (onPressed)
      Colors.grey, // 3º Parâmetro: Cor de Fundo (backgroundColor)
      Colors.black, // 4º Parâmetro: Cor do Texto (foregroundColor)
      1, // 5º Parâmetro: Flex (assumido como 1)
    );
  }

  Widget getBotaoOperacao(String descricao) {
    return getBotao(
      descricao,
      () {
        setState(() {
          if (operacao == "") {
            operacao = descricao;
            valor1 = double.parse(display);
            display = "";
          } else if (descricao == "=") {
            calcular();
          } else {
            calcular();
            valor1 = double.parse(display);
            operacao = descricao;
            display = "";
          }
        });
      },
      Colors.yellow,
      Colors.black,
      1,
    );
  }

  Widget getBotaoNumerico(String descricao) {
    var botaoNumerico = getBotao(
      descricao,
      () {
        setState(() {
          if (display == "0") {
            display = "";
            display = descricao;
          } else {
            display += descricao;
          }
        });
      },
      Colors.white,
      Colors.black,
      1,
    );

    if (descricao == "0") {
      botaoNumerico = SizedBox(
        height: 80,
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              if (display == "0") {
                if (descricao != "0") {
                  display = "";
                  display = descricao;
                }
              } else if (display != "0") {
                display += descricao;
              }
            });
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(4.0),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
          ),
          child: Text(descricao, style: TextStyle(fontSize: 30)),
        ),
      );
    }

    return botaoNumerico;
  }

  void calcular() {
    valor2 = double.parse(display);
    switch (operacao) {
      case "÷":
        double resultado = valor1 / valor2;
        display = resultado.toStringAsFixed(8);
        break;
      case "x":
        double resultado = valor1 * valor2;
        display = resultado.toStringAsFixed(8);
        break;
      case "+":
        double resultado = valor1 + valor2;
        display = resultado.toStringAsFixed(8);
        break;
      case "-":
        double resultado = valor1 - valor2;
        display = resultado.toStringAsFixed(8);
        break;
    }
  }
}
