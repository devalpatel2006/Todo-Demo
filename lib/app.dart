import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/config/app_config.dart';
import 'package:todo_app/core/security/security_blocked_screen.dart';
import 'package:todo_app/features/todo/presentation/screens/todo_screen.dart';

import 'core/security/jailbreak_check.dart';
import 'features/todo/bloc/todo_bloc.dart';
import 'features/todo/bloc/todo_event.dart';
import 'features/todo/data/local/todo_local_service.dart';
import 'features/todo/data/remote/todo_api_service.dart';
import 'features/todo/data/repository/todo_repository.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.instance.appName,
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<bool>(
        future: DeviceSecurityService.isDeviceCompromised(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.data == true) {
            return const SecurityBlockedScreen();
          }
          return BlocProvider(
            create: (_) =>
                TodoBloc(TodoRepository(TodoApiService(), TodoLocalService()))
                  ..add(LoadTodos()),
            child: TodoScreen(),
          );
        },
      ),
    );
  }
}
