import 'package:flutter/material.dart';
import 'package:flutter_catalog/pages/home_page.dart';
import 'package:flutter_catalog/utils/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  
  String name ="";
  bool changedButton = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/login_image.png',fit:BoxFit.cover
              ),
              SizedBox(
                height: 20.0,
                
              ),
              Text(
                "Welcome $name",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter username",
                    labelText: "Username",
                  ),
                  onChanged: (value){
                    name = value;
                    setState(() {
                      
                    });
                  },
                ),
                    TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    labelText: "Password",
                  ),
                ),
                    SizedBox(
                height: 30.0,
                ),

                InkWell(
                  onTap: () async {
                    setState(() {
                      changedButton = true;
                    });
                    await Future.delayed(Duration(seconds: 2));
                    Navigator.pushNamed(context, MyRoutes.HomeRoute);

                  },
                  child: AnimatedContainer(
                    duration: Duration(seconds: 1),
                    width: changedButton ?50 : 100,
                    height: 40,
                    
                    alignment: Alignment.center,
                    child: changedButton?Icon(
                      Icons.done,
                      color: Colors.white,
                      )
                      : Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                         fontWeight: FontWeight.bold,
                         fontSize: 16),
                        
                    ),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    // shape: changedButton?BoxShape.circle :BoxShape.rectangle,
                    borderRadius: 
                    BorderRadius.circular(changedButton ? 50 : 6),
                  ),
                  ),
                ),

                // ElevatedButton(
                //   child: Text("Login"),
                //   style: TextButton.styleFrom(minimumSize: Size(170, 50),
                //   shadowColor: Colors.lightBlueAccent),
                //   onPressed: (){
                //     Navigator.pushNamed(context, MyRoutes.HomeRoute);
                //   },
                //   )
              
             
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}