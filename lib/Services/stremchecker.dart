import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:remotefirealarm/Pages/LoginPage.dart';
import 'package:remotefirealarm/Pages/TestPage.dart';

import '../Pages/HomePage.dart';
import '../Pages/test2.dart';
import '../Widgets/DataWidget.dart';

class StreamChecker extends StatelessWidget {
  const StreamChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot){
          if(snapshot.hasData){
            return HomePage();
          }
          else{
            return LoginPage();
          }
        },
      ),
    );
  }
}
