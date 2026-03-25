import 'dart:math';

import 'package:flutter/material.dart';

class Task2 extends StatefulWidget {
  @override
  State<Task2> createState() {
    return _Task2State();
  }


}
class _Task2State extends State<Task2>{
  int index1=0;int index2=0;bool IsWiner=false;
Map<int,String>mp={
  0:"assets/images/dice1.png",
  1:"assets/images/dice2.png",
  2:"assets/images/dice3.png",
  3:"assets/images/dice4.png",
  4:"assets/images/dice5.png",
  5:"assets/images/dice6.png",
};
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.yellow,

      body: Center(
        child: GestureDetector(
          onTap: (){
            setState(() {
              index1 = Random().nextInt(mp.length);
              index2 = Random().nextInt(mp.length);
              if(index1==index2){
                IsWiner=true;
              }
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                if (IsWiner)

                  Text(
                    "Winner 🎉",
                    style: TextStyle(fontSize: 30),
                  )
                else
                Row(

                  children: [
                    Container(
                      padding:EdgeInsets.symmetric(horizontal: 5),
                        height: 185,
                        width: 185,
                        child: Image.asset(mp[index1]!)),
                    Container(
                        padding:EdgeInsets.symmetric(horizontal: 5),
                        height: 185,
                        width: 185,
                        child: Image.asset(mp[index2]!)),
                  ],
                ),
                SizedBox(height: 20),

              ],
            ),
          ),
        ),
      )

    );

  }

}