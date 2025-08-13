import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/auth_repo.dart';
import 'data/repositories/image_repo.dart';
import 'logic/login/login_bloc.dart';
import 'logic/login/login_event.dart';
import 'presentation/login_screen.dart';
import 'logic/image/image_bloc.dart';
import 'logic/image/image_event.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository = AuthRepository();
  final ImageRepository imageRepository = ImageRepository();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (_) => LoginBloc(authRepository: authRepository),
        ),
        BlocProvider<ImageBloc>(
          create: (_) => ImageBloc(imageRepository: imageRepository)
            ..add(FetchImages()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Findoc Assignment',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: LoginScreen(),
      ),
    );
  }
}
