import 'package:flutter/material.dart';
import 'package:flutter_belajar/about.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home:home(),
));

class home extends StatelessWidget{
  const home ({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width ,
        height: MediaQuery.of(context).size.height ,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/test.webp"),
            fit: BoxFit.cover,
          ),
        ),
        child:  Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width * 1,
              height: MediaQuery.of(context).size.shortestSide * 1.2,
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0),),
                color : Color.fromRGBO(252, 219, 138, 2),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage("images/R.jpeg"),
                      ),
                      Text("Rizki Ambon",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, color: Colors.black),
                      ),
                      Text("Vocational High School Student at SMK Wikrama Bogor ",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color:  Color(0xF9916B0D)),
                      ),

                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => about()),
                        );
                      },
                      child: Text(
                        'See More',
                        style: TextStyle(color: Colors.blue, fontSize: 18),
                      ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}