import 'package:flutter/material.dart';
import 'package:harryporra/screens/sorting_hat_screen.dart';

void main(){
  runApp(SortingHatApp());
}



class SortingHatApp extends StatelessWidget {
  const SortingHatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "chapeu seletor",
      debugShowCheckedModeBanner: false,
      home: SortingHatScreen(),
    );   
  }
}


