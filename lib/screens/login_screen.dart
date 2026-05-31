import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  TextEditingController usernameController =
  TextEditingController();

  TextEditingController passwordController =
  TextEditingController();

  void login() {

    String username =
        usernameController.text;

    String password =
        passwordController.text;

    if (username == "admin" &&
        password == "123") {

      Navigator.push(

        context,

        MaterialPageRoute(
          builder: (context) =>
              DashboardScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text("Invalid Login"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Color(0xff0A2647),

      body: Center(

        child: SingleChildScrollView(

          child: Container(

            width: 450,

            padding:
            EdgeInsets.all(30),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
              BorderRadius.circular(25),

              boxShadow: [

                BoxShadow(
                  color:
                  Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                )
              ],
            ),

            child: Column(

              mainAxisSize:
              MainAxisSize.min,

              children: [

                CircleAvatar(

                  radius: 50,

                  backgroundColor:
                  Color(0xff0A2647),

                  child: Icon(

                    Icons.security,

                    size: 60,

                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 20),

                Text(

                  "CRIMINAL RECORD\nMANAGEMENT SYSTEM",

                  textAlign:
                  TextAlign.center,

                  style: TextStyle(

                    fontSize: 28,

                    fontWeight:
                    FontWeight.bold,

                    color:
                    Color(0xff0A2647),
                  ),
                ),

                SizedBox(height: 40),

                TextField(

                  controller:
                  usernameController,

                  decoration:
                  InputDecoration(

                    labelText:
                    "Username",

                    prefixIcon:
                    Icon(Icons.person),

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                TextField(

                  controller:
                  passwordController,

                  obscureText: true,

                  decoration:
                  InputDecoration(

                    labelText:
                    "Password",

                    prefixIcon:
                    Icon(Icons.lock),

                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 35),

                SizedBox(

                  width: double.infinity,

                  height: 55,

                  child:
                  ElevatedButton(

                    onPressed:
                    login,

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Color(0xff0A2647),

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                    ),

                    child: Text(

                      "LOGIN",

                      style: TextStyle(

                        fontSize: 18,

                        fontWeight:
                        FontWeight.bold,

                        color:
                        Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}