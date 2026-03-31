import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      // Theme kept ✅
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
      ),

      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  var emailtext =TextEditingController();
  var passText = TextEditingController();
  // const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),

      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                obscureText: true,
                obscuringCharacter: '*',
                controller: passText,
                decoration: InputDecoration(
                  hintText: 'Enter password here ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              Container(
                height: 20,
              ),
              TextField(
                controller: emailtext,
                decoration:

                InputDecoration(
                    hintText:'Enter email here ',
                  focusedBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  enabledBorder:  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  // suffixText: "Username Exits",
                  suffixIcon: IconButton(
                    icon: Icon(Icons.remove_red_eye,color:Colors.orange),
                    onPressed: (){


                    },
                  ),
                  prefixIcon: Icon(Icons.email,color:Colors.orange)
                    
                ),
              ),
              ElevatedButton(onPressed: (){
String uEmail =emailtext.text.toString();
String uPass = passText.text;
print("Email: $uEmail, Pass:$uPass");
              }, child: Text("login"))

            ],
          ),
        ),
      ),
    );
  }
}
