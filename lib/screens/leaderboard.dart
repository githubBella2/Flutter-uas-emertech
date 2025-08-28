import 'package:flutter/material.dart';

class Leaderboard extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
      ),
      body: const Center(
        child: Text("This is Leaderboard "),
      ),
    );
  }
}