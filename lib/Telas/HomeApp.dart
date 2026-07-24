import 'package:flutter/material.dart';
import 'package:vidaativa/Telas/TelaHabitos.dart';
import 'package:vidaativa/Telas/TelaSaudeQuiz.dart';

class HomeApp extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF00897B),
        title: Text('VidaAtiva+', style: TextStyle(color: Color(0xFFF4F6F8),fontWeight: FontWeight.bold,fontSize: 25)),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Color(0xFF0D1B2A),
        child: ListView(
          children: [

            Align(
              alignment: AlignmentGeometry.topLeft,
              child: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
            ),

            DrawerHeader(
              child: Image.asset('assets/imagens/perfil_placeholder.png'),

            ),

            TextButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(),
              child: Text(
                'Home',
                style: TextStyle(color: Colors.white, fontSize: 30,fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>QuizScreen()));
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
      
      
      
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50,),
            
            Text('Bem-vindo ao VidaAtiva+',style: TextStyle(color:Color(0xFF0D1B2A),fontSize: 25,fontWeight: FontWeight.bold ),),

            Container(width: 350,height: 150,
              decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(20)),color: Color(0xFF00897B).withValues(alpha: 0.2),border: Border.all(color: Color(0xFF00897B),width: 2),),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    Text('Seus hábitos de hoje',style: TextStyle(color: Color(0xFF00897B),fontWeight: FontWeight.bold,fontSize: 20),),
                    Text('2/4',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),),
                    Text('hábitos concluídos',style: TextStyle(fontWeight: FontWeight.w300,fontSize: 15,color: Colors.black87),),
                  ],
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
