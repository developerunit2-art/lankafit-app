import 'package:flutter/material.dart';

void main() {
  runApp(LankaFitApp());
}

class LankaFitApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LankaFit',
      theme: ThemeData(
        primaryColor: Color(0xFF046A38),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF046A38)),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> slFoods = [
    {'name': 'சோறு & பருப்பு', 'cal': '350 kcal'},
    {'name': 'கொத்து ரொட்டி', 'cal': '450 kcal'},
    {'name': 'இடியாப்பம் 5', 'cal': '200 kcal'},
    {'name': 'கிரிபத்', 'cal': '320 kcal'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LankaFit 🇱🇰')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('இலங்கை உணவு Database', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          ...slFoods.map((food) => Card(
            child: ListTile(
              title: Text(food['name']!),
              trailing: Text(food['cal']!, style: TextStyle(color: Colors.orange)),
            ),
          )),
        ],
      ),
    );
  }
}