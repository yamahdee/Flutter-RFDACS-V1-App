import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:remotefirealarm/Pages/HomePage.dart';
import 'package:remotefirealarm/Pages/TestPage.dart';
import 'package:remotefirealarm/Services/Services.dart';
import 'SignupPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String email = "";
  String password = "";
  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading ? Center(
          child: CircularProgressIndicator(
            color: Theme
                .of(context)
                .primaryColor,)) : SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 60,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.black12,
                                  borderRadius: BorderRadius.circular(10)
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .spaceEvenly,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                8),
                                          ),
                                          elevation: 5
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 25.0),
                                        child: Text("Sign In", style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),),
                                      ),
                                    ),

                                    const SizedBox(width: 5,),

                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const SignupPage()));
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white10,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                8)
                                        ),
                                        elevation: 0,
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 25.0),
                                        child: Text("Sign Up", style: TextStyle(
                                            color: Colors.black38,
                                            fontWeight: FontWeight.bold),),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30,),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Welcome Back,",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),),
                                Text("Good to see you again.",
                                  style: TextStyle(fontSize: 15),)
                              ],
                            ),
                          ),
                          const SizedBox(height: 40,),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Form(
                              key: formKey,
                              child: Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius: BorderRadius.circular(10),

                                    ),
                                    child: TextFormField(
                                      // controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      decoration: const InputDecoration(
                                        prefixIcon: Icon(Icons.mail_outlined),
                                        labelText: "Email",
                                        hintText: "myEmail@serviceProvider.com",
                                        border: InputBorder.none,
                                        // errorStyle:
                                      ),
                                      onChanged: (value) {
                                        setState(() {
                                          email = value;
                                        });
                                      },
                                      validator: (value) {
                                        return RegExp(
                                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                            .hasMatch(value!)
                                            ? null
                                            : "Enter valid email";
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
                                      // controller: _passwordController,
                                      obscureText: true,
                                      decoration: const InputDecoration(
                                        prefixIcon: Icon(
                                            Icons.lock_outline_rounded),
                                        labelText: "Password",
                                        hintText: "**********",
                                        border: InputBorder.none,
                                      ),
                                      onChanged: (value) {
                                        setState(() {
                                          password = value;
                                        });
                                      },
                                      validator: (value) {
                                        if (value!.length < 6) {
                                          return "Password must be at least 6 characters";
                                        }
                                        else {
                                          return null;
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: TextButton(
                            onPressed: () {},
                            child: const Text("FORGOT PASSWORD")),
                      )
                    ]
                ),
                const SizedBox(height: 50,),
                ElevatedButton(
                  onPressed: () {
                    Login();
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 3
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 80.0, vertical: 14),
                    child: Text("Sign In", style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),),
                  ),
                ),
              ],
            ),
          )
      ),
    );
  }
  Login() async{
    if (formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      await authService.logInWithEmailandPassword(
          email, password).then((value) async {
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
// Errors
void showSnackbar(context, message, color){
  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:Text(message, style: const TextStyle(fontSize: 14),),
        backgroundColor: color,
        duration: const Duration(seconds: 5),
      )
  );
}