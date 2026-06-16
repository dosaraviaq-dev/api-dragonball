import 'package:dosq_repositorio/services/local_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PersonScreen extends StatelessWidget {
  const PersonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Person Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          color: Colors.black,
          child: Icon(
            Icons.person_off,
             color: Colors.white,
             size: 80,
             ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async{
          final auth =  LocalAuthService();
          if(await auth.isBiometricAvailable()==false) return;          
          if(await auth.authenticate()==false){
            print('Autenticación fallida');
          }else{
            print('Autenticación exitosa');
            context.push('/register_person');
          }
        },        
        child: Icon(Icons.fingerprint, size: 40,color: Colors.black,),
      ),
    );
  }
}