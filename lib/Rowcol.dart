import 'package:flutter/material.dart';
import 'package:whatshapp/WhatsAppCallScreen.dart';


class dialPad extends StatefulWidget {
  const dialPad({super.key});

  @override
  State<dialPad> createState() => _dialPadState();
}

class _dialPadState extends State<dialPad> {


  TextEditingController _txtnum = TextEditingController();
  var frm = GlobalKey<FormState>();
  var phno="";
  var res="";
  var p="";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.grey),
      darkTheme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Dialpad",
              style: TextStyle(color: Colors.white, fontSize: 35),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: frm,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          controller: _txtnum,
                          cursorColor: Colors.grey,
                          cursorErrorColor: Colors.red,
                          decoration: InputDecoration(border: InputBorder.none),
                          validator: (val){
                            if(val==null|| val.isEmpty){
                              return "Contact number cannot be empty";
                            }
                            if(!RegExp(r"^\d{10}$").hasMatch(val)){
                              return"Contact number must be 10 digits";
                            }
                            return null;
                          },
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (phno.isNotEmpty) {
                              phno = phno.substring(0, phno.length - 1);
                              _txtnum.text = phno;
                            }
                          });
                        },
                        icon: Icon(Icons.backspace_outlined),
                      ),
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: (){
                        print("1");
                        setState(() {
                          phno = phno + "1";
                          _txtnum.text = phno;
                        });
                      },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Center(
                          child: Text(
                            "1",
                            style: TextStyle(
                              color: Colors.indigo,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        print("2");
                        setState(() {
                          phno = phno + "2";
                          _txtnum.text = phno;
                        });
                      },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "2",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "ABC",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        print("3");
                        setState(() {
                          phno = phno + "3";
                          _txtnum.text = phno;
                        });
                      },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "3",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "DEF",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(onTap: (){
                      print("4");
                      setState(() {
                        phno = phno + "4";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "4",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "GHI",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),
                    GestureDetector(onTap: (){
                      print("5");
                      setState(() {
                        phno = phno + "5";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child:Column(
                          children: [
                            Text(
                              "5",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "JKL",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(onTap: (){
                      print("6");
                      setState(() {
                        phno = phno + "6";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child:Column(
                          children: [
                            Text(
                              "6",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "MNO",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize:15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),

                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(onTap: (){
                      print("7");
                      setState(() {
                        phno = phno + "7";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child:Column(
                          children: [
                            Text(
                              "7",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "PQRS",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),
                    GestureDetector(onTap: (){
                      print("8");
                      setState(() {
                        phno = phno + "8";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child:Column(
                          children: [
                            Text(
                              "8",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "TUV",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),
                    GestureDetector(onTap: (){
                      print("9");
                      setState(() {
                        phno = phno + "9";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "9",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "WXYZ",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),

                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(onTap: (){
                      print("*");
                      setState(() {
                        phno = phno + "*";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        alignment: Alignment.center,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Text(
                          "*",
                          style: TextStyle(
                            color: Colors.indigo,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),),
                    ),
                    GestureDetector(onTap: (){
                      setState(() {
                        phno = phno + "0";
                        _txtnum.text = phno;
                      });
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child:Column(
                          children: [
                            Text(
                              "0",
                              style: TextStyle(
                                color: Colors.indigo,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "+",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),),
                    ),
                    GestureDetector(onTap: (){
                      print("#");
                    },
                      child: Container(
                        height: 70,
                        width: 90,
                        alignment: Alignment.center,
                        margin: EdgeInsets.all(20),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(700),
                        ),
                        child: Text(
                          "#",
                          style: TextStyle(
                            color: Colors.indigo,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 70,
                      width: 90,
                      alignment: Alignment.center,
                      margin: EdgeInsets.all(20),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.shade300,
                        borderRadius: BorderRadius.circular(400),
                      ),
                      child: Center(child: IconButton(onPressed: (){
                        print("I am calling");
                        if(frm.currentState!.validate()){
                          var phno=_txtnum.text.toString();
                          setState(() {
                            p=phno;
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>WhatsAppCallScreen()));
                          });
                        }else{
                          res="less than 10 numbers";
                        }

                      }, icon: Icon(Icons.call,color: Colors.green.shade100,),),
                      ),
                    ),
                  ],

                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}