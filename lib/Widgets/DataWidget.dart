// import 'package:firebase_database/ui/firebase_animated_list.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/widgets.dart';
// import '../Services/Services.dart';
// import 'LoginPage.dart';
// import 'package:remotefirealarm/Widgets/DataWidget.dart';
// import 'package:remotefirealarm/main.dart';
//
//
// // TODO: Add stream controller
// import 'package:rxdart/rxdart.dart';
// // used to pass messages from event handler to the UI
// final _messageStreamController = BehaviorSubject<RemoteMessage>();
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//
//   AuthService authService = AuthService();
//   User? user; // Declare user variable
//   Query databaseRef = FirebaseDatabase.instance.ref().
//   child("users/${FirebaseAuth.instance.currentUser!.uid}/FireAlarmData");
//   final DatabaseReference _database =
//   FirebaseDatabase.instance.reference().child("sensors/values");
//   double _hum = 0;
//   double _temp = 0;
//   double _flameSensor = 0;
//   double _mq2 = 0;
//   double _mq135 = 0;
//
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     // Fetch current user when the widget initializes
//     user = FirebaseAuth.instance.currentUser;
//     _setupDatabaseListener();
//   }
//   void _setupDatabaseListener() {
//     _database.onValue.listen((event) {
//       final data = event.snapshot.value;
//       if (data != null && data is Map) {
//         setState(() {
//           _hum = data['hum'] ?? 0;
//           _temp = data['temp']?? 0;
//           _flameSensor = data['flame_sensor'] ?? 0;
//           _mq2 = data['mq_2']?? 0;
//           _mq135 = data['mq_135'] ?? 0;
//         });
//       }
//     });
//   }
//
//   String _lastMessage = "";
//
//   _MyHomePageState() {
//     _messageStreamController.listen((message) {
//       setState(() {
//         if (message.notification != null) {
//           _lastMessage = 'Received a notification message:'
//               '\nTitle=${message.notification?.title},'
//               '\nBody=${message.notification?.body},'
//               '\nData=${message.data}';
//         } else {
//           _lastMessage = 'Received a data message: ${message.data}';
//         }
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color.fromRGBO(24, 151, 80, 1),
//         toolbarHeight: 60,
//         title: const Column(
//             children:[
//               SizedBox(height: 15,),
//               Text("Fire System",
//                 style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 30),
//               ),
//             ]),
//
//         actions: [
//           IconButton(
//             color: Colors.white,
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder: (context) {
//                   return AlertDialog(
//                     title: const Text("LOGOUT"),
//                     content: const Text("Are you sure you want to logout?"),
//                     actions: [
//                       TextButton(
//                         onPressed: () async {
//                           authService.signOut();
//                           Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(builder: (context) => const LoginPage()),
//                                 (route) => false,
//                           );
//                         },
//                         child: const Text(
//                           "YES",
//                           style: TextStyle(color: Colors.black),
//                         ),
//                       ),
//                       TextButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: const Text(
//                           "NO",
//                           style: TextStyle(color: Colors.red,),
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               );
//             },
//             icon: const Icon(Icons.logout),
//           ),
//         ],
//       ),
//       body: Container(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Container(
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: _mq135 == 1.0?
//                     const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(12, 106, 66, 1),
//                         Color.fromRGBO(24, 151, 81, 1)
//                       ],
//                     ) : const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(112, 9, 33, 1),
//                         Color.fromRGBO(239, 14, 30, 1)
//                       ],
//                     )
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text("MQ-135 Gas Sensor",style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900,fontSize: 25),),
//                           Text(_mq135 == 1.0? "No Gas Leaks detected" : "Gas Leak Detected",
//                               style: const TextStyle(color: Colors.white,)
//                           )
//                         ],
//                       ),
//                     ),
//                     Spacer(flex: 2,),
//                     Opacity(
//                         opacity: 0.4,
//                         child: Image.asset('assets/images/gas copy.png',scale: 4.5)),
//                   ],
//                 ),
//               ),
//             ),
//
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Container(
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: _flameSensor == 1.0?
//                     const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(12, 106, 66, 1),
//                         Color.fromRGBO(24, 151, 81, 1)
//                       ],
//                     ) : const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(112, 9, 33, 1),
//                         Color.fromRGBO(239, 14, 30, 1)
//                       ],
//                     )
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text("Flame Sensor",style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900,fontSize: 25),),
//
//                           Text(
//                               _flameSensor == 1.0? "No Flame Detected" : "Flame Detected"
//                               , style: const TextStyle(color: Colors.white,))
//                         ],
//                       ),
//                     ),
//                     Spacer(flex: 2,),
//                     Opacity(
//                         opacity: 0.5,
//                         child: Image.asset(
//                           'assets/images/flame copy.png',scale: 4.5,)),
//                   ],
//                 ),
//               ),
//             ),
//
//
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Container(
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: _mq2 == 1.0?
//                     const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(12, 106, 66, 1),
//                         Color.fromRGBO(24, 151, 81, 1)
//                       ],
//                     ) : const LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors:
//                       [Color.fromRGBO(239, 14, 30, 1),
//                         Color.fromRGBO(112, 9, 33, 1)
//                       ],
//                     )
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text("MQ-02 Smoke Sensor",style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900,fontSize: 25),),
//                           Text(_mq2 == 1.0 ? "No Smoke Leaks Detected" : "Smoke Leak Detected",
//                               style: const TextStyle(color: Colors.white,))
//                         ],
//                       ),
//                     ),
//                     Spacer(flex: 2),
//                     Opacity(
//                         opacity: 0.5,
//                         child: Image.asset('assets/images/smoke copy.png',scale: 4.5,)),
//                   ],
//                 ),
//               ),
//             ),
//
//             Padding(
//               padding: const EdgeInsets.all(15),
//               child: Container(
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: _temp <= 35.0?
//                     const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(12, 106, 66, 1),
//                         Color.fromRGBO(24, 151, 81, 1)
//                       ],
//                     ) : const LinearGradient(
//                       begin: Alignment.bottomRight,
//                       end: Alignment.topLeft,
//                       colors:
//                       [Color.fromRGBO(112, 9, 33, 1),
//                         Color.fromRGBO(239, 14, 30, 1)
//                       ],
//                     )
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text("DHT11 Sensor",style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900,fontSize: 25),),
//                           Text("Temperature: $_temp \n Humidity: $_hum", style: const TextStyle(color: Colors.white,))
//                         ],
//                       ),
//                     ),
//                     Spacer(flex: 2,),
//                     Opacity(
//                         opacity: 0.7,
//                         child: Image.asset( _temp <= 35.0? 'assets/images/Untitled-1 copy.png': 'assets/images/hot copy.png',scale: 4.2,)),
//                   ],
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
