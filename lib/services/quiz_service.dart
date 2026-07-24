import 'package:flutter/services.dart';
import 'package:vidaativa/Data/Questoes.dart';
import 'dart:convert';

class QuizService {
  static Future<List<Questao>> carregarQuestoes() async{
    try{
      final String conteudoJson = await rootBundle.loadString('assets/banco/bancoSaude.json');
      final Map<String,dynamic> dadosDecodificados = json.decode(conteudoJson);
      final List<dynamic> listaDeQuestoesJson = dadosDecodificados['questoes'];

      List<Questao> listaDeQuestoes = listaDeQuestoesJson
      .map((itemJson)=>Questao.fromJson(itemJson)).toList();

      return listaDeQuestoes;}
    catch (e){
      print('erro ao carregar arquivo Json: $e');
      rethrow;
    }
  }
}