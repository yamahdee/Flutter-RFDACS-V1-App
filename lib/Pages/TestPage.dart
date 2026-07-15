import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class SensorDataScreen extends StatefulWidget {
  @override
  _SensorDataScreenState createState() => _SensorDataScreenState();
}

class _SensorDataScreenState extends State<SensorDataScreen> {
  DatabaseReference _databaseRef = FirebaseDatabase.instance.ref();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sensor Data'),
      ),
      body: Center(
        child: StreamBuilder(
          stream: _databaseRef.child('/test/stream/number').onValue,
          builder: (context, snapshot) {
            if (snapshot.hasData && snapshot.data != null) {
              // Retrieve DataSnapshot from Event
              DataSnapshot dataSnapshot = snapshot.data!.snapshot;

              // Check if dataSnapshot has valid value
              if (dataSnapshot.value != null &&
                  dataSnapshot.value is Map<dynamic, dynamic>) {
                // Cast dataSnapshot.value to Map<dynamic, dynamic>
                Map<dynamic, dynamic> number =
                dataSnapshot.value as Map<dynamic, dynamic>;

                // Display sensor data in UI
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('MQ-135: ${number['MQ135']}'),
                    // Text('MQ-2: ${sensorData['MQ2']}'),
                    // Text('Flame Sensor: ${sensorData['Flame']}'),
                    // Text('Infrared Sensor: ${sensorData['Infrared']}'),
                  ],
                );
              } else {
                return Text('Invalid sensor data'); // Handle invalid data scenario
              }
            } else {
              return CircularProgressIndicator(); // Show loading indicator while data is loading
            }
          },
        ),
      ),
    );
  }
}
