class Habitos {

  final int id;
  final String nome;
  final int metaDiaria;
  final String unidade;
  final String icone;


  int progresso;

  Habitos({
    required this.id,
    required this.nome,
    required this.metaDiaria,
    required this.unidade,
    required this.icone,
    this.progresso = 0
});

  double get porcentagem => progresso / metaDiaria;

  bool get concluido => progresso >= metaDiaria;

  factory Habitos.fromJson(Map<String, dynamic> json) {
    return Habitos(
      // Garante que se o id for nulo por algum motivo, assume 0
      id: json['id'] ?? 0,

      // Lé o nome corretamente
      nome: json['nome'] ?? '',

      // ATENÇÃO AQUI: Garante a leitura da chave 'meta_diaria' usada no JSON
      metaDiaria: json['meta_diaria'] ?? json['metaDiaria'] ?? 0,

      unidade: json['unidade'] ?? '',
      icone: json['icone'] ?? '',

      // Tratamento para progresso
      progresso: json['progresso'] ?? 0,
    );
  }
}