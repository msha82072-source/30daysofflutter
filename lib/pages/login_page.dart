import 'package:flutter/material.dart';
import 'package:flutter_catalog/utils/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changedButton = false;

  final _formKey = GlobalKey<FormState>();

  MoveToHome(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        changedButton = true;
      });
      await Future.delayed(const Duration(seconds: 1));
      await Navigator.pushNamed(context, MyRoutes.HomeRoute);
      setState(() {
        changedButton = false;
      });
    }
  }

  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F9),
      body: Stack(
        children: [
          // Decorative blue circles
          Positioned(
            top: -60,
            right: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF0B57D0),
              ),
            ),
          ),
          Positioned(
            bottom: -70,
            left: -50,
            child: Container(
              width: 180,
              height: 180,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF0B57D0),
              ),
            ),
          ),

          // Main content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        "SIGN IN",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[900],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Username
                      TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.person),
                          hintText: "Enter Username",
                          filled: true,
                          fillColor: const Color(0xFFF7F9FB),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Username cannot be empty";
                          }
                          return null;
                        },
                        onChanged: (value) {
                          name = value;
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 16),

                      // Password
                      TextFormField(
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock),
                          hintText: "Enter Password",
                          filled: true,
                          fillColor: const Color(0xFFF7F9FB),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Password cannot be empty";
                          } else if (value.length < 6) {
                            return "Password length must be at least 6";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 28),

                      // Animated Login Button
                      Center(
                        child: Material(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(
                              changedButton ? 50 : 8),
                          child: InkWell(
                            splashColor: Colors.blueAccent,
                            onTap: () => MoveToHome(context),
                            child: AnimatedContainer(
                              duration: const Duration(seconds: 1),
                              width: changedButton ? 50 : 140,
                              height: 45,
                              alignment: Alignment.center,
                              child: changedButton
                                  ? const Icon(Icons.done,
                                      color: Colors.white)
                                  : const Text(
                                      "Login",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Footer Links
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forget Password?",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Don't have an account?",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter_catalog/utils/routes.dart';


// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
  
//   String name ="";
//   bool changedButton = false;
  

//   final _formKey = GlobalKey<FormState>();
//   MoveToHome(BuildContext context)async{
//     if (_formKey.currentState!.validate()){
//     setState(() {
//       changedButton = true;
                          
//       });
//     await Future.delayed(Duration(seconds: 2));
//     await Navigator.pushNamed(context, MyRoutes.HomeRoute);
           
//     setState(() {
//        changedButton = false;
//      });
//     }
                      
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: const Color.fromARGB(255, 238, 235, 235),
//       child: SingleChildScrollView(
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               Image.asset(
//                 'assets/images/login_image.png',fit:BoxFit.cover
//                 ),
//                 SizedBox(
//                   height: 20.0,
                  
//                 ),
//                 Text(
//                   "Welcome $name",
//                   style: TextStyle(
//                     fontSize: 30,
//                     fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(
//                   height: 20.0,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(15.0),
//                   child: Column(
//                     children: [
//                       TextFormField(
//                     decoration: InputDecoration(
//                       prefixIcon: const Icon(Icons.person_2),
//                       hintText: "Enter username",
//                       labelText: "Username",
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return "Username cannot be Empty";
//                     }
//                     return null;
//                     },
//                     onChanged: (value){
//                       name = value;
//                       setState(() {
                        
//                       });
//                     },
//                   ),
//                       TextFormField(
//                     obscureText: true,
//                     decoration: InputDecoration(
//                       prefixIcon: const Icon(Icons.lock),
//                       hintText: "Enter password",
//                       labelText: "Password",
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return "Password cannot be Empty";
//                     }
//                     else if (value.length < 6) {
//                         return "Password length atleast 6 ";
//                     }
//                     return null;
//                     },
//                   ),
//                       SizedBox(
//                   height: 30.0,
//                   ),
          
//                   Material(
//                     color: Colors.deepPurple,
//                     borderRadius: 
//                         BorderRadius.circular(changedButton ? 50 : 6),
//                     child: InkWell(
//                       splashColor: Colors.redAccent,
//                       onTap: () => MoveToHome(context),
                        
//                       child: AnimatedContainer(
//                         duration: Duration(seconds: 1),
//                         width: changedButton ?50 : 100,
//                         height: 40,
                        
//                         alignment: Alignment.center,
//                         child: changedButton?Icon(
//                           Icons.done,
//                           color: Colors.white,
//                           )
//                           : Text(
//                           "Login",
//                           style: TextStyle(
//                             color: Colors.white,
//                              fontWeight: FontWeight.bold,
//                              fontSize: 16),
                            
//                         ),
                      
//                       ),
//                     ),
//                   ),
          

//                     ],
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }