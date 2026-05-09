import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CitationPage(),
    );
  }
}

class CitationPage extends StatefulWidget {
  @override
  _CitationPageState createState() => _CitationPageState();
}

class _CitationPageState extends State<CitationPage> {

  List<String> citations = [
    "Le succès vient avec le travail.",
    "Ne jamais abandonner.",
    "Chaque jour est une nouvelle chance.",
    "Crois en toi.",
    "Le savoir est une arme."
  ];

  int index = 0;

  void changerCitation() {
    setState(() {
      index = (index + 1) % citations.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Citations Motivantes"),
      ),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(
                citations[index],
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              ElevatedButton(
                onPressed: changerCitation,
                child: Text("Nouvelle citation"),
              )

            ],
          ),
        ),
      ),
    );
  }
}