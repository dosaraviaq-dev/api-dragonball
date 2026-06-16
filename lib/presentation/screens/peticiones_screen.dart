import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class PeticionesScreen extends StatelessWidget {
  const PeticionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DragonBall();
  }
}

// Otra clase de tipo statefull
class DragonBall extends StatefulWidget {
  const DragonBall({super.key});

  @override
  State<DragonBall> createState() => _DragonBallState();
}

class _DragonBallState extends State<DragonBall> {
  // llamando a mi librerioa dio
  final dio = Dio();
  // declarando mi variable el cual obtendra a mis personsajes
  List personajes = [];

  // metodo que espara un resultado futuro
  Future<void> obtenerPersonajes() async {
    final repuesta = await dio.get('https://dragonball-api.com/api/characters');

    setState(() {
      personajes = repuesta.data['items'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personajes', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black87,
      ),
      body: Column(
        children: [        
          Expanded(
            child: ListView.builder(
              itemCount: personajes.length,
              itemBuilder: (context, index) {
                final personaje = personajes[index];
                return ListTile(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Image.network(personaje['image'], width: 80),
                      Column(
                        children: [
                          Text(personaje['name']),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(personaje['ki']),
                              Icon(
                                Icons.star_purple500_outlined,
                                color: Colors.amber,
                              ),
                              Icon(
                                Icons.star_purple500_outlined,
                                color: Colors.amber,
                              ),
                              Icon(
                                Icons.star_purple500_outlined,
                                color: Colors.amber,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
          onPressed: obtenerPersonajes,
          child: const Text(
            'Cargar Personajes',
            style: TextStyle(color: Colors.black),
          ),
        ),
    );
  }
}
