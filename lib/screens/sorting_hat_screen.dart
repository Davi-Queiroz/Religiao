import 'dart:math';

import 'package:flutter/material.dart';
import 'package:harryporra/components/hogwarts_logo.dart';
import 'package:harryporra/components/sorting_button.dart';

class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen> {

List<String> houses =["PCC","League of Legends","Masonaria","Fã do cellbit"];

String houseSelected = "";
SortingState state = SortingState.idle;


Future<void> sortHouse() async{
  Random r = Random();

  setState(() {
    state=SortingState.sorting;
    houseSelected="";
  });
 await Future.delayed(Duration(seconds: 10));

  setState(() {
    state=SortingState.result;
  houseSelected=houses[r.nextInt(houses.length)];
  });

 await  Future.delayed(Duration(seconds: 3));

  setState(() {
    state=SortingState.idle;
  houseSelected=houses[r.nextInt(houses.length)];
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink,
      body: Column(
        children: [
          HogwartsLogo(),
          SizedBox(height: 32),
          Text(houseSelected,style: TextStyle(color: Colors.blueAccent,fontSize: 28),),
          SizedBox(height: 32),
    SortingButton(state: state,onPressed: sortHouse,)
        ],
      ),
    );
  }
}