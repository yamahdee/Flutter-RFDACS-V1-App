import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  // Login Service
  Future logInWithEmailandPassword(String email, String password)async{
    try{
      User user = (await firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password)).user!;
      if(user!=null){
        return true;
      }
    }
    on FirebaseAuthException catch (e){
      return e.message;
    }
  }
//SingUp Service
  Future signupWithEmailandPassword(
      String email, String password, String confirm_Password
      )async{
    try {
      User user = (await firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password)).user!;
      if (user!= null){
        // await DatabaseService(uid: user.uid).savingUserData(username, email);
        return true;
      }
    }on FirebaseAuthException catch (e){
      return e.message;
    }
  }

  //Logout Service
  Future signOut() async{
    try {
      await firebaseAuth.signOut();
    }catch (e){
      return null;
    }
  }
}