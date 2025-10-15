import 'package:flutter/material.dart';

class Classtwo extends StatefulWidget {
  @override
  _ClassTwoState createState() => _ClassTwoState();
}

class _ClassTwoState extends State<Classtwo> {
  final List<TextEditingController> _controllers =
      List.generate(3, (_) => TextEditingController());

  double _average = 0;

  void _calculateAverage() {
    final grades = _controllers.map((c) => double.tryParse(c.text) ?? 0).toList();
    setState(() {
      _average = grades.reduce((a, b) => a + b) / grades.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CONTROL ESTADISTICO DE LA CALIDAD'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ...List.generate(3, (i) => TextField(
              controller: _controllers[i],
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Parcial ${i + 1}'),
            )),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculateAverage,
              child: Text('Calcular Promedio'),
            ),
            SizedBox(height: 20),
            Text(
              'Promedio: ${_average.toStringAsFixed(2)}',
            ),
          ],
        ),
      ),
    );
  }
}