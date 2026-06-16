import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // TextEditindController --> Es un controlador para los campos de texto
  final nombresController= TextEditingController();  
  final numeroCelularController= TextEditingController();
  final contraController= TextEditingController();
  bool esVerdadero=false;
  bool activo=false;
  String genero = 'Femenino';
  DateTime? fechaNamicimiento;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register Screen'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      // Form --> Es un widget
      body:SingleChildScrollView(
        child: Form(
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nombres'
                ),
                controller: nombresController,
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Número de Celular'
                ),
                controller: numeroCelularController,
                keyboardType: TextInputType.phone
              ),   
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Contraseña'
                ),
                controller: contraController,     
                obscureText: true        
              ), 
              Checkbox(
                value: esVerdadero,
                onChanged: (bool? value) {
                  setState((){});
                  esVerdadero=value!;                
                },
              ),
              CheckboxListTile(
                title: const Text('Aceptar terminos'),
                value: esVerdadero,
                onChanged: (valor){
                  setState((){});
                  esVerdadero=valor!;                
                }
              ),
              Switch(
                value: activo,
                onChanged: (valor){
                  setState((){});
                  activo=valor;
                }
              ),
              SwitchListTile(
                title: Text('Modo Oscuro'),
                value: activo,
                 onChanged: (valor){
                  setState((){});
                  activo=valor;
                }
              ),
              Radio(
                value: 'Masculino',
                groupValue: genero,
                onChanged: (valor){
                  setState((){});
                  genero=valor!;
                }
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                ),
                onPressed: ()async {
                 final fecha = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100)
                 );
                 if(fecha !=null){
                  setState(() {
                    fechaNamicimiento=fecha;
                  });
                 }
                 print('Fecha de nacimiento: $fechaNamicimiento');
                },
                child: const Text(
                  'Guardar',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25
                    )
                    ),
              )         
            ],
          ),
        ),
      ),
    );
  }
}