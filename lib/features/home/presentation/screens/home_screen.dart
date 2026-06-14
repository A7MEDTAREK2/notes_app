import 'package:app_notes/core/utils/txt_style.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../widgets/grid_note.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String userName =
        FirebaseAuth.instance.currentUser?.displayName ?? "User";

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(

                  "${"home_hello".tr()}$userName 😊",
                  style: TxtStyle.size24w400black,
                ),
              ),
              const Expanded(child: GridNote()),
            ],
          ),
        ),
      ),
    );
  }
}