import 'package:flutter/material.dart';
import 'package:remotefirealarm/Pages/HomePage.dart';
import 'package:remotefirealarm/Pages/TestPage.dart';
import 'package:remotefirealarm/Services/Services.dart';
import 'LoginPage.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _isLoading = false;
  final formKey = GlobalKey<FormState>();
  String email = "";
  String password = "";
  String confirm_password = "";
  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading ? Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).primaryColor,)):SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                const SizedBox(height: 60,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,),
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          ElevatedButton (
                            onPressed: (){
                              Navigator.pop(context, MaterialPageRoute(builder: (context)=> const LoginPage()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white10,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.0),
                              child: Text("Sign In", style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold),),
                            ),
                          ),

                          const SizedBox(width: 0,),

                          ElevatedButton (
                            onPressed: (){

                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,

                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                elevation: 5
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.0),
                              child: Text("Sign Up",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              ],
            ),
            const SizedBox(height: 30,),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hello There!",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),),
                  Text("Fill in the information to Sign Up",
                    style: TextStyle(fontSize: 15),),

                ],
              ),
            ),
            const SizedBox(height: 40,),
            Padding(
              padding:  const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    // Container(
                    //   decoration: BoxDecoration(
                    //     color: Colors.black12,
                    //     borderRadius: BorderRadius.circular(10),
                    //
                    //   ),
                    //   child: TextFormField(
                    //     decoration: const InputDecoration(
                    //       prefixIcon: Icon(Icons.person),
                    //       labelText: "Fullname",
                    //       hintText: "Peter Parker",
                    //       border: InputBorder.none,
                    //     ),
                    //     onChanged: (value){
                    //       setState(() {
                    //         username = value;
                    //       });
                    //     },
                    //   ),
                    // ),
                    // SizedBox(height: 20,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),

                      ),
                      child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.mail_outlined),
                            labelText: "Email",
                            hintText: "myEmail@serviceProvider.com",
                            hintStyle: TextStyle(color: Colors.black38),
                            border: InputBorder.none,
                          ),
                          onChanged: (value){
                            email = value;
                          },
                          validator: (value) {
                            return RegExp( r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value!)? null : "Enter valid email";
                          }
                      ),
                    ),
                    const SizedBox(height: 20,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),

                      ),
                      child: TextFormField(
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline_rounded),
                          labelText: "Password",
                          hintText: "**********",
                          border: InputBorder.none,
                        ),
                        onChanged: (value){
                          setState(() {
                            password = value;
                          });
                        },
                        validator: (value){
                          if (value!.length < 6 ){
                            return "Password must be 6 Characters above";
                          }
                          else{
                            return null;
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 20,),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),

                      ),
                      child: TextFormField(
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline_rounded),
                          labelText: "Confirm Password",
                          hintText: "**********",
                          border: InputBorder.none,
                        ),
                        onChanged: (value){
                          setState(() {
                            confirm_password = value;
                          });
                        },
                        validator: (value){
                          if(confirm_password!=password){
                            return "Password doesn't match!";
                          }
                          else{
                            return null;
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 50,),
                    ElevatedButton(
                      onPressed: (){
                        SignUp();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 3
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 80.0, vertical: 14),
                        child: Text("Sign Up", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),),
    );
  }
  SignUp()async{
    if (formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      await authService.signupWithEmailandPassword(
          email, password, confirm_password).then((value)async{
        if (value == true) {
          Navigator.pushReplacement(context, MaterialPageRoute(
              builder: (context) => const HomePage()));
        }
        else {
          setState(() {
            _isLoading = false;
          });
          showSnackbar(context, value, Colors.red);
        }
      });
    }
  }
}
