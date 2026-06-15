import 'package:app_notes/core/utils/colors%20manegments.dart';
import 'package:app_notes/core/widgets/main_layout.dart';
import 'package:app_notes/features/auth/presentation/screens/signup.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/theming.dart';
import 'features/auth/logic/cubit.dart';
import 'features/auth/presentation/screens/login.dart';
import 'features/splash/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translation',
      fallbackLocale: const Locale('ar'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => ThemeCubit()..loadTheme()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (context, currentTheme) {
          return MaterialApp(
            title: 'App Notes',
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            theme: currentTheme,

            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
class AuthGate extends StatelessWidget {

const AuthGate({super.key});



@override

Widget build(BuildContext context) {

return StreamBuilder<User?>(

stream: FirebaseAuth.instance.authStateChanges(),

builder: (context, snapshot) {

if (snapshot.connectionState == ConnectionState.waiting) {

return const Scaffold(

body: Center(child: CircularProgressIndicator()),

);

}



if (snapshot.hasData) {

return const MainLayout();

}



return Login();

},

);

}}