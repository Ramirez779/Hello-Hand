import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'screens/test_screen.dart';
import 'screens/home_screen.dart';
import 'screens/menu_conversacion_rapida_screen.dart';
import 'screens/menu_conversacion_grupal_screen.dart';
import 'screens/menu_crear_conversacion_grupal_screen.dart';
import 'screens/menu_unirse_conversacion_grupal_screen.dart';
import 'screens/menu_crear_conversacion_rapida_screen.dart';
import 'screens/menu_unirse_conversacion_rapida_screen.dart';
import 'screens/conversacion_grupal_screen.dart';
import 'screens/conversacion_rapida_screen.dart';
import 'services/api_service.dart';
import 'services/websocket_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => HomeScreen(),
        ),
        GoRoute(
          path: '/test',
          builder: (context, state) => TestScreen(),
        ),
        GoRoute(
          path: '/menu-conversacion-rapida',
          builder: (context, state) => MenuConversacionRapidaScreen(),
        ),
        GoRoute(
          path: '/menu-crear-conversacion-rapida',
          builder: (context, state) => MenuCrearConversacionRapidaScreen(),
        ),
        GoRoute(
          path: '/menu-unirse-conversacion-rapida',
          builder: (context, state) => MenuUnirseConversacionRapidaScreen(),
        ),
        GoRoute(
          path: '/menu-conversacion-grupal',
          builder: (context, state) => MenuConversacionGrupalScreen(),
        ),
        GoRoute(
          path: '/menu-crear-conversacion-grupal',
          builder: (context, state) => MenuCrearConversacionGrupalScreen(),
        ),
        GoRoute(
          path: '/menu-unirse-conversacion-grupal',
          builder: (context, state) => MenuUnirseConversacionGrupalScreen(),
        ),
        GoRoute(
          path: '/conversacion-rapida/:roomId',
          builder: (context, state) {
            final roomId = state.pathParameters['roomId']!;
            final name = state.uri.queryParameters['name'] ?? '';
            final isCreator = state.uri.queryParameters['isCreator'] == 'true';

            return ConversacionRapidaScreen(
              roomId: roomId,
              participantName: name,
              isCreator: isCreator,
            );
          },
        ),
      ],
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ApiService(),
        ),
        ChangeNotifierProvider(
          create: (context) => WebSocketService(),
        ),
      ],
      child: MaterialApp.router(
        title: 'HelloHand',
        theme: ThemeData(
          primarySwatch: Colors.purple,
          useMaterial3: true,
        ),
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
