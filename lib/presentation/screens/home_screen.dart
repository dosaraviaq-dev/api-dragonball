import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          color: Colors.blueAccent,
          child: Icon(Icons.home, size: 50),
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: (){
          print('estas presionando el boton');
          context.push('/person_screen');
        },
         icon: Icon(
          Icons.navigate_next_sharp,
          size: 70,
          color: Colors.black,
          ),
         ),
    );
  }
}