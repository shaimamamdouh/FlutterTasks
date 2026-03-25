import 'package:flutter/material.dart';

class Quizpage extends StatefulWidget {
  @override
  State<Quizpage> createState() {
    return _QuizpageState();
  }
/*
* GestureDetector(// دي ويدجت بتخلي اي حاجة كليكابل
              onTap: (){// لما ادوس على الويدجت ايه اللي يحصل
                setState(() {// دي بقا اللي بتنفذ التغيير وتعمل ريبلد
                  counter++;
                });

              },
*
* */

}
class _QuizpageState extends State<Quizpage>{
  int index=0;
  List<String>q=["q1","q2","q3","q4"];
  List<String>a=["true","false","true","true"];
  List<Icon>score=[];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              Spacer(flex: 2,),// المساحة اللي فوق ضعف اللي تحت
              Center(child: Text(index < q.length ? q[index] : "Finished 🎉",style: TextStyle(color: Colors.white,fontSize: 30),)),
              Spacer(),// تدي مساحة بين اللي قبلها واللي بعدها توديها اخر المساحة المتاحة
              GestureDetector(
                onTap: (){

                  setState(() {
                    if(index>=q.length){

                      return;}

                   if(a[index]=="true"){
                     score.add(Icon(Icons.check,color: Colors.green,));
                   }
                   else{
                     score.add(Icon(Icons.close,color: Colors.red,));
                   }
                    index++;

                  });


                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  color: Colors.green,
                  child: Center(child: Text("True",style: TextStyle(fontSize: 30,color: Colors.white),)),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: (){

                  setState(() {
                    if(index>=q.length){

                      return;}


                      if(a[index]=="false"){
                        score.add(Icon(Icons.check,color: Colors.green,));
                      }
                      else{
                        score.add(Icon(Icons.close,color: Colors.red,));
                      }
                    index++;

                  });
                },
                child: Container(
                  width: double.infinity,
                  height: 50,
                  color: Colors.red,
                  child: Center(child: Text("False",style: TextStyle(fontSize: 30,color: Colors.white),)),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: score,
              )
            ],
          ),
        ),

      );

  }

}