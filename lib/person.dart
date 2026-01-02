class Person {
  String name;
  double weight;
  double height;

  Person(this.name, this.weight, this.height);

  double get imc {
    if (height == 0) return 0; // Evita divisão por zero
    return weight / (height * height);
  }

  String get imcClassification {
    double imc = this.imc;
    return switch(imc) {
      < 16 => "Magreza grave",
      < 17 => "Magreza moderada",
      < 18.5 => "Magreza leve",
      < 25 => "Saudável",
      < 30 => "Sobrepeso",
      < 35 => "Obesidade Grau I",
      < 40 => "Obesidade Grau II",
      _ => "Obesidade Grau III",
    };
  }
}
