import 'dart:io';

import 'package:calcula_imc_dio/person.dart';

void main(List<String> arguments) {
  String name = readConsole("Digite seu nome: ") ?? "Anonimo";

  double weight = double.tryParse(readConsole("Digite seu peso (ex: 80.5): ") ?? "") ?? 0.0;

  double height = double.tryParse(readConsole("Digite sua altura (ex: 1.80): ") ?? "") ?? 0.0;

  try {
    Person person = Person(name, weight, height);

    print("\n--------------------------");
    print("Nome: ${person.name}");
    print("IMC: ${person.imc.toStringAsFixed(2)}");
    print("Classificação: ${person.imcClassification}");

  } catch (e) {
    print("Erro ao calcular: $e");
  }
}

String? readConsole(String text) {
  print(text);
  String? value = stdin.readLineSync();
  return value;
}