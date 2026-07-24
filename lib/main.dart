import 'package:flutter/material.dart';
import 'package:vidaativa/Telas/HomeApp.dart';

void main(){
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget{
  Widget build(BuildContext context){
    return MaterialApp( debugShowCheckedModeBanner: false,
      home: HomeApp(),
    );
  }
}