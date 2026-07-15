import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class NumbersDisplay extends StatefulWidget {
  @override
  _NumbersDisplayState createState() => _NumbersDisplayState();
}

class _NumbersDisplayState extends State<NumbersDisplay> {
  final DatabaseReference _database =
  FirebaseDatabase.instance.reference().child('test/stream/number');

  double _hum = 0;
  double _temp = 0;
  double _flameSensor = 0;
  double _mq2 = 0;
  double _mq135 = 0;


  @override
  void initState() {
    super.initState();
    _setupDatabaseListener();
  }

  void _setupDatabaseListener() {
    _database.onValue.listen((event) {
      final data = event.snapshot.value;
      if (data != null && data is Map) {
        setState(() {
          _hum = data['hum'] ?? 0;
          _temp = data['temp']?? 0;
          _flameSensor = data['flame_sensor'] ?? 0;
          _mq2 = data['mq_2']?? 0;
          _mq135 = data['mq_135'] ?? 0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Streamed Number'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              'Temperature: $_temp',
              style: TextStyle(fontSize: 24),
            ),
            Text(
              'Humidity: $_hum',
              style: TextStyle(fontSize: 24),
            )
          ],
        ),
      ),
    );
  }
}
