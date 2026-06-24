import 'package:flutter/material.dart';
import 'package:whatshapp/Homepage.dart';
import 'package:whatshapp/Nav.dart';


class loginform extends StatefulWidget {
  const loginform({super.key});

  @override
  State<loginform> createState() => _loginformState();
}

class _loginformState extends State<loginform> {
  TextEditingController _txtm = TextEditingController();
  TextEditingController _txtp = TextEditingController();
  var m ="";
  var p ="";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Whatsapp",style: TextStyle(fontSize: 20),),),
      body: Container(

        decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage("https://wallpapercave.com/wp/wp2939993.jpg"),
              fit:BoxFit.fill,
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.person,size: 100,),
                  SizedBox(height: 10),
                  //    Text("mobile number"),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      prefix: Icon(Icons.numbers,color: Colors.black),
                      hintText: 'Enter your mobile number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    controller: _txtm,
                    validator: (val) {
                      if(val.toString().isEmpty)
                      {
                        return"please enter valid number";
                      }
                      else{
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 10),
                  Divider(),
                  SizedBox(height: 10),
                  //     Text("password"),
                  TextFormField(
                    obscureText: true,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      prefix: Icon(Icons.lock),
                      hintText: 'Enter your password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    controller: _txtp,
                    validator: (val){
                      if(val.toString().isEmpty)
                      {
                        return"password is empty";
                      }
                      else
                      {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 40,),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      m= _txtm.text.toString();
                      p= _txtp.text.toString();
                    });
                    if (m == "9998887776" && p == "123456") {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => Nav(),
                      ));
                    }
                    else
                    {
                      print("invalid user");
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("invalid number or password"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                      child: Text("submit")),

                ],
              ),

            )
          ],
        ),
      ),
    );
  }


}
