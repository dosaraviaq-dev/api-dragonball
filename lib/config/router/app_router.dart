import 'package:dosq_repositorio/presentation/screens/home_screen.dart';
import 'package:dosq_repositorio/presentation/screens/person_screen.dart';
import 'package:dosq_repositorio/presentation/screens/peticiones_screen.dart';
import 'package:dosq_repositorio/presentation/screens/register_screen.dart';
import 'package:go_router/go_router.dart';

final goRouter = GoRouter(
 initialLocation: '/peticiones',
  routes: [
    GoRoute(
      path: '/home_screen',
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: '/person_screen',
      builder: (context, state) => PersonScreen(),
    ),
      GoRoute(
        path: '/register_person',
        builder: (context, state) => RegisterScreen(),
    ),
      GoRoute(
        path: '/peticiones',
        builder: (context, state) => PeticionesScreen(),
    )
  ]
  );