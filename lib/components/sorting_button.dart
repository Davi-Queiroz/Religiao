import 'package:flutter/material.dart';


enum SortingState{
idle,
sorting,
result
}


class SortingButton extends StatelessWidget {
  const SortingButton({super.key,required this.state,required this.onPressed});

final SortingState state;
final VoidCallback onPressed;


  @override
  Widget build(BuildContext context) {

    String text;

    switch(state){
      case SortingState.idle:
      text = "Decobrir minha religiao";
      break;

      case SortingState.sorting:
      text="pensando................";
      break;

      case SortingState.result:
      text="Seja bem vindo a sua nova religiao";
      break;
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: ElevatedButton(onPressed: state== SortingState.idle ? onPressed:null, child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/icone_chapeu_seletor.png",
          height: 40,
          color: Colors.black87,),
          SizedBox(width: 12,),
          Text(text,style: TextStyle(fontSize: 18),)
        ],
      )),
      );
  }
}