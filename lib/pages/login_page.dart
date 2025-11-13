import 'package:flutter/material.dart';
import 'package:flutter_catalog/utils/routes.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  
  String name ="";
  bool changedButton = false;
  

  final _formKey = GlobalKey<FormState>();
  MoveToHome(BuildContext context)async{
    if (_formKey.currentState!.validate()){
    setState(() {
      changedButton = true;
                          
      });
    await Future.delayed(Duration(seconds: 2));
    await Navigator.pushNamed(context, MyRoutes.HomeRoute);
           
    setState(() {
       changedButton = false;
     });
    }
                      
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color.fromARGB(255, 238, 235, 235),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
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
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person_2),
                      hintText: "Enter username",
                      labelText: "Username",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Username cannot be Empty";
                    }
                    return null;
                    },
                    onChanged: (value){
                      name = value;
                      setState(() {
                        
                      });
                    },
                  ),
                      TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      hintText: "Enter password",
                      labelText: "Password",
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Password cannot be Empty";
                    }
                    else if (value.length < 6) {
                        return "Password length atleast 6 ";
                    }
                    return null;
                    },
                  ),
                      SizedBox(
                  height: 30.0,
                  ),
          
                  Material(
                    color: Colors.deepPurple,
                    borderRadius: 
                        BorderRadius.circular(changedButton ? 50 : 6),
                    child: InkWell(
                      splashColor: Colors.redAccent,
                      onTap: () => MoveToHome(context),
                        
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
                      
                      ),
                    ),
                  ),
          

                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}