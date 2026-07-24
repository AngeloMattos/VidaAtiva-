import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:vidaativa/Data/Habitos.dart';

class TelaHabitos extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => TelaHabitosState();
}

class TelaHabitosState extends State<TelaHabitos> {
  // Simulando os dados vindos do JSON
  final Map<String, dynamic> dadosJson = {
    "habitos": [
      {
        "id": 1,
        "nome": "Beber 2L de água",
        "meta_diaria": 8,
        "unidade": "copos",
        "icone": "agua"
      },
      {
        "id": 2,
        "nome": "Caminhar",
        "meta_diaria": 30,
        "unidade": "minutos",
        "icone": "caminhada"
      },
      {
        "id": 3,
        "nome": "Dormir bem",
        "meta_diaria": 8,
        "unidade": "horas",
        "icone": "sono"
      },
      {
        "id": 4,
        "nome": "Frutas e Vegetais",
        "meta_diaria": 5,
        "unidade": "porções",
        "icone": "alimentacao"
      }
    ]
  };

  List<Habitos> listaHabitos = [];
  
  void resetarProgressoDiario(){
    setState(() {
      for(var habito in listaHabitos){
        habito.progresso=0;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Dia resetado!'),
    duration: Duration(seconds: 2),));
  }

  @override
  void initState() {
    super.initState();
    // Converte a lista de Maps do JSON em uma Lista de Objetos Habitos
    List<dynamic> lista = dadosJson['habitos'];
    listaHabitos = lista.map((item) => Habitos.fromJson(item)).toList();
  }

  // Calcula o progresso geral de todos os hábitos
  double get progressoGeral {
    if (listaHabitos.isEmpty) return 0.0;
    double somaPorcentagens = listaHabitos.fold(0.0, (soma, item) => soma + item.porcentagem);
    return (somaPorcentagens / listaHabitos.length).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    DateTime hoje = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF00897B),
        title: const Text(
          'Hábitos Track',
          style: TextStyle(
            color: Color(0xFFF4F6F8),
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "${hoje.day}/${hoje.month}/${hoje.year}",
            style: const TextStyle(fontSize: 25),
          ),
          const SizedBox(height: 20),

          // Indicador circular mostrando a média geral dos hábitos
          CircularPercentIndicator(
            radius: 80,
            lineWidth: 12,
            percent: progressoGeral,
            progressColor: Colors.blue,
            center: Text(
              '${(progressoGeral * 100).round()}%',
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 20),

          // Lista dinâmica dos hábitos
          Expanded(
            child: ListView.builder(
              itemCount: listaHabitos.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final habito = listaHabitos[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.teal.shade100,
                        child: Icon(
                          _obterIcone(habito.icone),
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              habito.nome,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text("${habito.progresso} / ${habito.metaDiaria} ${habito.unidade}"),
                            const SizedBox(height: 5),
                            LinearProgressIndicator(
                              value: habito.porcentagem.clamp(0.0, 1.0),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (habito.progresso < habito.metaDiaria) {
                              habito.progresso++;
                            }
                          });
                        },
                        icon: const Icon(Icons.add_circle),
                        color: Colors.teal,
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (habito.progresso > 0) {
                              habito.progresso--;
                            }
                          });
                        },
                        icon: const Icon(Icons.remove_circle),
                        color: Colors.orange,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          ElevatedButton(onPressed: (){
            resetarProgressoDiario();
          },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,minimumSize: Size(400, 70)),
              child: Text('Resetar Dia',style: TextStyle(color: Colors.white,fontSize: 20),))
        ],
      ),
    );
  }

  // Função para mapear as strings do JSON para Icones do Flutter
  IconData _obterIcone(String nomeIcone) {
    switch (nomeIcone) {
      case 'agua':
        return Icons.water_drop;
      case 'caminhada':
        return Icons.directions_walk;
      case 'sono':
        return Icons.bed;
      case 'alimentacao':
        return Icons.restaurant;
      default:
        return Icons.check_box;
    }
  }
}