
class Questao {
  final int id;
  final String tipo;
  final String enunciado;
  final List<String>? alternativas;
  final String? respostaCorreta;
  final int peso;
  final List<String>? itens;
  final List<int>? ordemCorreta;


  Questao({
    required this.id,
    required this.tipo,
    required this.enunciado,
    this.alternativas,
    required this.peso,
    this.itens,
    this.ordemCorreta,
    this.respostaCorreta,
  });

  factory Questao.fromJson(Map<String, dynamic> json) {
    return Questao(
      id: json['id'],
      tipo: json['tipo'],
      enunciado: json['enunciado'],
      peso: json['peso'],
      alternativas: json['alternativas'] != null
          ? List<String>.from(json['alternativas'])
          : null,
      respostaCorreta: json['resposta_correta'],
      itens: json['itens'] != null ? List<String>.from(json['itens']) : null,
      ordemCorreta: json['ordem_correta'] != null
          ? List<int>.from(json['ordem_correta'])
          : null,
    );
  }
}