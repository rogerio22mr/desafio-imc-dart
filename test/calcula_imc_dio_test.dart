import 'package:calcula_imc_dio/person.dart';
import 'package:test/test.dart';

void main() {
  group('Testes da Classe Person |', () {

    test('Deve calcular o IMC corretamente para valores padrões', () {
      final pessoa = Person("Bruno", 80.0, 1.80);
      final imc = pessoa.imc;

      expect(imc, closeTo(24.69, 0.01));
    });

    test('Deve retornar classificação "Saudável"', () {
      final pessoa = Person("Bruno", 80.0, 1.80);
      expect(pessoa.imcClassification, equals("Saudável"));
    });

    test('Deve retornar classificação "Obesidade Grau I"', () {
      final pessoa = Person("Carlos", 100.0, 1.75);
      expect(pessoa.imcClassification, equals("Obesidade Grau I"));
    });

    test('Deve lidar com altura zero (evitar divisão por zero)', () {
      final pessoa = Person("Bug", 80.0, 0.0);

      expect(pessoa.imc, equals(0.0));
      expect(pessoa.imcClassification, equals("Magreza grave")); // < 16
    });
  });
}
