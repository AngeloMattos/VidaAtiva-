import 'package:flutter/material.dart';
import 'package:vidaativa/Data/Questoes.dart';
import 'package:vidaativa/Telas/HomeApp.dart';
import 'package:vidaativa/Telas/TelaHabitos.dart';
import 'package:vidaativa/services/quiz_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<List<Questao>> _futureQuestoes;

  int _indiceAtual = 0;
  int _pontuacaoTotal = 0;

  List<String> _opcoesOrdem = [];

  @override
  void initState() {
    super.initState();

    _futureQuestoes = QuizService.carregarQuestoes();
  }

  void _responder(bool acertou, int peso) {
    if (acertou) {
      _pontuacaoTotal += peso;
    }

    setState(() {
      _indiceAtual++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF00897B),
        title: Text(
          'SaúdeQuiz',
          style: TextStyle(
            color: Color(0xFFF4F6F8),
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Color(0xFF0D1B2A),
        child: ListView(
          children: [
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),

            DrawerHeader(
              child: Image.asset('assets/imagens/perfil_placeholder.png'),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeApp()),
                );
              },
              style: ElevatedButton.styleFrom(),
              child: Text(
                'Home',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => QuizScreen()),
                );
              },
              style: ElevatedButton.styleFrom(),
              child: Text(
                'SaúdeQuiz',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>TelaHabitos()));
              },
              style: ElevatedButton.styleFrom(),
              child: Text(
                'HábitosTrack',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            TextButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(),
              child: Text(
                'ReflexGame',
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            SizedBox(height: 250),
            TextButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(),
              child: Text(
                'Sair',
                style: TextStyle(color: Color(0xFFFF6F00), fontSize: 25),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
          ],
        ),
      ),

      body: FutureBuilder<List<Questao>>(
        future: _futureQuestoes,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Erro ao carregar perguntas."));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Nenhuma pergunta encontrada."));
          }

          final questoes = snapshot.data!;

          // Final do quiz

          if (_indiceAtual >= questoes.length) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const Text(
                    "Quiz concluído!",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Pontuação: $_pontuacaoTotal",
                    style: const TextStyle(fontSize: 22),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _indiceAtual = 0;
                        _pontuacaoTotal = 0;
                      });
                    },

                    child: const Text("Reiniciar Quiz"),
                  ),
                ],
              ),
            );
          }

          final questaoAtual = questoes[_indiceAtual];

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                Text(
                  "Pergunta ${_indiceAtual + 1} de ${questoes.length}",

                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                const SizedBox(height: 20),

                Text(
                  questaoAtual.enunciado,

                  style: const TextStyle(
                    fontSize: 22,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Expanded(child: _construirOpcoes(questaoAtual)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _construirOpcoes(Questao questao) {

    if (questao.tipo == 'ORDEM') {

      if (_opcoesOrdem.isEmpty) {
        _opcoesOrdem = List<String>.from(
          questao.itens ?? [],
        );

        _opcoesOrdem.shuffle();
      }

      return Column(
        children: [
          Expanded(
            child: ReorderableListView(
              children: [
                for (int i = 0; i < _opcoesOrdem.length; i++)
                  ListTile(
                    key: ValueKey(_opcoesOrdem[i]),

                    title: Text(_opcoesOrdem[i]),

                    leading: const Icon(Icons.drag_handle),
                  ),
              ],

              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) {
                    newIndex--;
                  }

                  final item = _opcoesOrdem.removeAt(oldIndex);

                  _opcoesOrdem.insert(newIndex, item);
                });
              },
            ),
          ),

          ElevatedButton(
            onPressed: () {
              bool acertou = true;

              for (int i = 0; i < _opcoesOrdem.length; i++) {
                if (_opcoesOrdem[i] != questao.alternativas?[i]) {
                  acertou = false;
                  break;
                }
              }

              _opcoesOrdem.clear();

              _responder(acertou, questao.peso);
            },

            child: const Text("Confirmar"),
          ),
        ],
      );
    }

    if (questao.tipo == "VF") {
      return Column(
        children: [
          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {
                bool acertou = questao.respostaCorreta == 0;

                _responder(acertou, questao.peso);
              },

              child: const Text("Verdadeiro"),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {
                bool acertou = questao.respostaCorreta == 1;

                _responder(acertou, questao.peso);
              },

              child: const Text("Falso"),
            ),
          ),
        ],
      );
    }

    // ==============================
    // MULTIPLA ESCOLHA
    // ==============================

    return ListView.builder(
      itemCount: questao.alternativas?.length ?? 0,

      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),

          child: SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {
                bool acertou = index == questao.respostaCorreta;

                _responder(acertou, questao.peso);
              },

              child: Text(questao.alternativas?[index] ?? "Sem resposta"),
            ),
          ),
        );
      },
    );
  }
}
