import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:thursday/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final Box aspirasi = Hive.box('aspirasi');
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  void login(){
    if(usernameController.text == "akuadmin" &&
    passwordController.text == "hanyabolehadmin"){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Berhasil",style: TextStyle(fontWeight: FontWeight.bold),),
    backgroundColor: Color.fromARGB(255, 68, 12, 221),));
    Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
    }else{
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Username atau Password Salah",style: TextStyle(fontWeight: FontWeight.bold),),
    backgroundColor: Color.fromARGB(255, 236, 42, 68),));
    }
  }
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("INPUT ASPIRASI",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: LinearGradient(colors: [
            Color.fromARGB(255, 68, 12, 221),
            Color.fromARGB(255, 204, 45, 236),
            Color.fromARGB(255, 236, 42, 68),
            Color.fromARGB(255, 255, 190, 11),
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(Icons.admin_panel_settings,size: 100,color: Color.fromARGB(255, 204, 45, 236),),
            SizedBox(height: 30,),
              TextField(controller: usernameController,
                decoration: InputDecoration(
                  label: Text("USERNAME",style: TextStyle(fontWeight: FontWeight.bold),),
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(height: 10,),
              TextField(controller: passwordController,
             obscureText: _isObscure,
                decoration: InputDecoration(
                  label: Text("PASSWORD",style: TextStyle(fontWeight: FontWeight.bold),),
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(onPressed: (){setState(() {
                    _isObscure = !_isObscure;
                  });}, icon: Icon(_isObscure? Icons.visibility_off : Icons.visibility,))
                ),
              ),
              SizedBox(height: 30,),
              SizedBox(
                child: ElevatedButton(onPressed: login, child: Text('LOGIN',style: TextStyle(fontWeight: FontWeight.bold),),
                style: ElevatedButton.styleFrom(backgroundColor: Color.fromARGB(255, 204, 45, 236),foregroundColor: Colors.white,),),
                width: double.infinity,
              ),
          ],
        ),
      ),
    );
  }
}