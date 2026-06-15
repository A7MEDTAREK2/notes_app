import 'package:app_notes/core/theme/theming.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../widgets/grid_note.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String userName =
        FirebaseAuth.instance.currentUser?.displayName ?? "User";

    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, currentTheme) {
        final isDark = currentTheme.brightness == Brightness.dark;

        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF1C1A18) : const Color(0xFFFFF8EE),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      context.tr("home_hello") + " $userName 😊",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black, // ✅
                      ),
                    ),
                  ),
                  const Expanded(child: GridNote()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}